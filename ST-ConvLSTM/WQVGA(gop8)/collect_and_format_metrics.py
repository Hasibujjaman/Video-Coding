#!/usr/bin/env python3
"""
collect_and_format_metrics.py  — GOP-8 version

1. Parses all gop_metrics.csv across QPs [37, 42, 47, 51] for each sequence
   in Class A, A1, A2, B, C, D to collect average PSNR and SSIM for VVC and Model.
2. Uses compute_bitrate.py logic to calculate original (R1) and model (R2) bitrates for GOP 8.
3. Uses vmaf_calculate.py logic to collect/compute VMAF values for VVC (VMAF1) and Model (VMAF2).
4. Saves all collected data into:
   - 'collected_all_metrics.csv': Comprehensive tabular metrics sheet
   - 'matlab_data_psnr.txt'    : Formatted MATLAB struct blocks for PSNR BD curve script
   - 'matlab_data_ssim.txt'    : Formatted MATLAB struct blocks for SSIM BD curve script
   - 'matlab_data_vmaf.txt'    : Formatted MATLAB struct blocks for VMAF BD curve script
   - 'matlab_data_all.txt'     : Formatted MATLAB struct blocks with all metrics combined
"""

import os
import re
import sys
from pathlib import Path
import pandas as pd
import numpy as np

# Ensure workspace is in sys.path to import local modules
WORKSPACE_DIR = Path(__file__).resolve().parent
if str(WORKSPACE_DIR) not in sys.path:
    sys.path.insert(0, str(WORKSPACE_DIR))

import compute_bitrate as cb
import vmaf_calculate as vc


# =============================================================================
# CONFIGURATION
# =============================================================================

BASE_DIR = WORKSPACE_DIR
QPS = [37, 42, 47, 51]
GOP_SIZE = 8  # GOP-8: model predicts frames at POC % 8 == 7

# Sequence ordering per class matching MATLAB BD-curve scripts
CLASSES_CONFIG = [
    {
        "class_id": 1,
        "class_name": "Class A",
        "dir_name": "ClassA",
        "sequences": [
            "Traffic",
        ],
    },
    {
        "class_id": 2,
        "class_name": "Class A1",
        "dir_name": "ClassA1",
        "sequences": [
            "Campfire",
        ],
    },
    {
        "class_id": 3,
        "class_name": "Class A2",
        "dir_name": "ClassA2",
        "sequences": [
            "CatRobot",
            "DaylightRoad2",
        ],
    },
    {
        "class_id": 4,
        "class_name": "Class B",
        "dir_name": "ClassB",
        "sequences": [
            "BasketballDrive",
            "BQTerrace",
            "Cactus",
            "MarketPlace",
            "Kimono",
            "ParkScene",
        ],
    },
    {
        "class_id": 5,
        "class_name": "Class C",
        "dir_name": "ClassC",
        "sequences": [
            "BasketballDrill",
            "BQMall",
            "PartyScene",
            "RaceHorses",
        ],
    },
    {
        "class_id": 6,
        "class_name": "Class D",
        "dir_name": "ClassD",
        "sequences": [
            "BasketballPass",
            "RaceHorses",
            "BlowingBubbles",
            "BQSquare",
        ],
    },
]

OUTPUT_DIR = BASE_DIR / "matlab_bd_data_output"


# =============================================================================
# DATA EXTRACTION HELPERS
# =============================================================================

def parse_gop_psnr_ssim(csv_path):
    """
    Parses gop_metrics.csv to compute average PSNR and SSIM for VVC and Model.
    """
    df = pd.read_csv(csv_path)
    # Use numeric POC rows to compute exact mean across all coded frames
    numeric_df = df[df["POC"].notna()]
    if not numeric_df.empty:
        psnr1 = float(numeric_df["PSNR_vvc_orig"].mean())
        psnr2 = float(numeric_df["PSNR_pred_orig"].mean())
        ssim1 = float(numeric_df["SSIM_vvc_orig"].mean())
        ssim2 = float(numeric_df["SSIM_pred_orig"].mean())
    else:
        avg_row = df[df["frame"] == "AVG_ALL_FRAMES"].iloc[0]
        psnr1 = float(avg_row["PSNR_vvc_orig"])
        psnr2 = float(avg_row["PSNR_pred_orig"])
        ssim1 = float(avg_row["SSIM_vvc_orig"])
        ssim2 = float(avg_row["SSIM_pred_orig"])
    return psnr1, psnr2, ssim1, ssim2


def compute_bitrate_r1_r2(encode_log_path, gop_size=8):
    """
    Computes original reported bitrate (R1) and model bitrate with predicted POCs
    removed (R2) using compute_bitrate.py logic.
    GOP-8: model predicts frames where POC % 8 == 7.
    """
    frames, total_frames, reported_bitrate = cb.parse_log(str(encode_log_path))
    total_bits = sum(frames.values())
    fps = cb.derive_frame_rate(total_bits, total_frames, reported_bitrate)
    all_pocs = sorted(frames.keys())
    pred = cb.predicted_pocs(all_pocs, gop_size)
    pred_bits = sum(frames[p] for p in pred)
    new_total_bits = total_bits - pred_bits
    new_bitrate = (new_total_bits / total_frames) * fps / 1000.0
    return reported_bitrate, new_bitrate


def get_vmaf_scores(qp_dir, ref_yuv, width, height, fps, force=False):
    """
    Retrieves VMAF scores from existing json logs or computes them on the fly.
    Recomputes if JSON is missing or if the corresponding YUV file is newer than the JSON log.
    """
    vvc_json = qp_dir / "vmaf_vvc.json"
    prop_json = qp_dir / "vmaf_proposed.json"

    vvc_yuv = qp_dir / "recon.yuv"
    if not vvc_yuv.exists():
        c_cands = sorted(qp_dir.glob("C_*.yuv"))
        vvc_yuv = c_cands[0] if c_cands else None

    prop_yuv = qp_dir / "predicted.yuv"
    if not (prop_yuv and prop_yuv.exists()):
        p_cands = sorted(qp_dir.glob("P_*.yuv"))
        prop_yuv = p_cands[0] if p_cands else None

    # VVC baseline VMAF
    vvc_vmaf = vc.extract_mean_vmaf_score(vvc_json)
    recompute_vvc = force or (vvc_vmaf is None) or (vvc_yuv and vvc_json.exists() and vvc_yuv.stat().st_mtime > vvc_json.stat().st_mtime)
    if recompute_vvc and vvc_yuv and ref_yuv:
        ok = vc.run_ffmpeg_vmaf(vvc_yuv, ref_yuv, width, height, fps, vvc_json)
        vvc_vmaf = vc.extract_mean_vmaf_score(vvc_json) if ok else None

    # Proposed model VMAF
    prop_vmaf = vc.extract_mean_vmaf_score(prop_json)
    recompute_prop = force or (prop_vmaf is None) or (prop_yuv and prop_json.exists() and prop_yuv.stat().st_mtime > prop_json.stat().st_mtime)
    if recompute_prop and prop_yuv and prop_yuv.exists() and ref_yuv:
        ok = vc.run_ffmpeg_vmaf(prop_yuv, ref_yuv, width, height, fps, prop_json)
        prop_vmaf = vc.extract_mean_vmaf_score(prop_json) if ok else None

    return vvc_vmaf, prop_vmaf


def format_vector(vals):
    """
    Formats a list of numbers into MATLAB column vector: [v1; v2; v3; v4]
    """
    return "[" + "; ".join(f"{v:.4f}" for v in vals) + "]"


# =============================================================================
# MAIN EXTRACTION & FORMATTING PIPELINE
# =============================================================================

def main():
    import argparse
    parser = argparse.ArgumentParser(description="Collect and format metrics for MATLAB BD-curve scripts — GOP-8")
    parser.add_argument("--force", action="store_true", help="Force recomputation of VMAF scores even if cached")
    args, _ = parser.parse_known_args()
    force_recompute = args.force

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    print("=" * 80)
    print("  COLLECTING METRICS & GENERATING MATLAB BD-CURVE STRUCTS (GOP 8)")
    print("=" * 80)

    csv_rows = []
    classes_data = []

    for class_info in CLASSES_CONFIG:
        c_idx = class_info["class_id"]
        c_name = class_info["class_name"]
        dir_name = class_info["dir_name"]
        enc_dir = BASE_DIR / dir_name / "encoded"
        orgs_dir = BASE_DIR / dir_name / "orgs"

        class_dict = {
            "class_id": c_idx,
            "class_name": c_name,
            "sequences": [],
        }

        # Find sequence folders matching configured names
        all_seq_dirs = [d for d in enc_dir.iterdir() if d.is_dir() and not d.name.startswith(".")]

        for s_idx, seq_base in enumerate(class_info["sequences"], start=1):
            matches = [d for d in all_seq_dirs if d.name.startswith(seq_base)]
            if not matches:
                print(f"[WARN] Sequence folder not found for {seq_base} in {dir_name}")
                continue
            seq_dir = matches[0]
            seq_full_name = seq_dir.name

            # Metadata & reference file
            width, height, fps = vc.parse_video_metadata(seq_full_name)
            ref_yuv = orgs_dir / f"{seq_full_name}_F32.yuv"
            if not ref_yuv.exists():
                ref_candidates = list(orgs_dir.glob(f"{seq_base}*_F32.yuv"))
                ref_yuv = ref_candidates[0] if ref_candidates else None

            # Fallback: locate original YUV and ensure trimmed 32-frame reference exists
            if not ref_yuv or not ref_yuv.exists():
                orig_yuv = vc.find_orig_yuv(BASE_DIR / dir_name, seq_dir, seq_full_name)
                if orig_yuv:
                    ref_yuv = vc.ensure_trimmed_32_frame_orig(orig_yuv, orgs_dir, width, height)

            print(f"[{c_name}] Sequence #{s_idx}: {seq_base} ({seq_full_name}) ...", flush=True)

            r1_list = []
            r2_list = []
            psnr1_list = []
            psnr2_list = []
            ssim1_list = []
            ssim2_list = []
            vmaf1_list = []
            vmaf2_list = []

            for qp in QPS:
                qp_dir = seq_dir / f"QP_{qp}"
                if not qp_dir.exists():
                    qp_dir = seq_dir / f"QP{qp}"

                # 1. PSNR and SSIM
                gop_csv = qp_dir / "gop_metrics.csv"
                psnr1, psnr2, ssim1, ssim2 = parse_gop_psnr_ssim(gop_csv)

                # 2. Bitrate (R1, R2) — GOP_SIZE=8 so predicted POCs are POC % 8 == 7
                log_file = qp_dir / "encode.log"
                r1, r2 = compute_bitrate_r1_r2(log_file, GOP_SIZE)

                # 3. VMAF (VMAF1, VMAF2)
                vmaf1, vmaf2 = get_vmaf_scores(qp_dir, ref_yuv, width, height, fps, force=force_recompute)

                r1_list.append(r1)
                r2_list.append(r2)
                psnr1_list.append(psnr1)
                psnr2_list.append(psnr2)
                ssim1_list.append(ssim1)
                ssim2_list.append(ssim2)
                vmaf1_list.append(vmaf1)
                vmaf2_list.append(vmaf2)

                csv_rows.append({
                    "Class": c_name,
                    "Sequence": seq_base,
                    "Full_Folder": seq_full_name,
                    "QP": qp,
                    "R1 (VVC kbps)": round(r1, 4),
                    "R2 (Model kbps)": round(r2, 4),
                    "ΔBitrate (%)": round(100.0 * (r2 - r1) / r1, 2),
                    "PSNR1 (VVC)": round(psnr1, 4),
                    "PSNR2 (Model)": round(psnr2, 4),
                    "ΔPSNR": round(psnr2 - psnr1, 4),
                    "SSIM1 (VVC)": round(ssim1, 4),
                    "SSIM2 (Model)": round(ssim2, 4),
                    "ΔSSIM": round(ssim2 - ssim1, 4),
                    "VMAF1 (VVC)": round(vmaf1, 4) if vmaf1 is not None else None,
                    "VMAF2 (Model)": round(vmaf2, 4) if vmaf2 is not None else None,
                    "ΔVMAF": round(vmaf2 - vmaf1, 4) if (vmaf1 is not None and vmaf2 is not None) else None,
                })

            class_dict["sequences"].append({
                "seq_id": s_idx,
                "name": seq_base,
                "R1": r1_list,
                "R2": r2_list,
                "PSNR1": psnr1_list,
                "PSNR2": psnr2_list,
                "SSIM1": ssim1_list,
                "SSIM2": ssim2_list,
                "VMAF1": vmaf1_list,
                "VMAF2": vmaf2_list,
            })

        classes_data.append(class_dict)

    # =========================================================================
    # SAVE CSV DATA
    # =========================================================================
    df_metrics = pd.DataFrame(csv_rows)
    csv_out_path = OUTPUT_DIR / "collected_all_metrics.csv"
    df_metrics.to_csv(csv_out_path, index=False, encoding="utf-8-sig")
    print(f"\n[OK] Saved all metrics table to: {csv_out_path}")

    # =========================================================================
    # GENERATE MATLAB TEXT FILES
    # =========================================================================

    # 1. PSNR MATLAB block
    psnr_lines = []
    for c in classes_data:
        c_id = c["class_id"]
        psnr_lines.append(f"% --- {c['class_name']} ---")
        psnr_lines.append(f"classes({c_id}).className = '{c['class_name']}';")
        psnr_lines.append(f"classes({c_id}).sequences = struct();")
        for s in c["sequences"]:
            s_id = s["seq_id"]
            prefix = f"classes({c_id}).sequences({s_id})"
            psnr_lines.append(f"{prefix}.name  = '{s['name']}';")
            psnr_lines.append(f"{prefix}.R1    = {format_vector(s['R1'])};")
            psnr_lines.append(f"{prefix}.PSNR1 = {format_vector(s['PSNR1'])};")
            psnr_lines.append(f"{prefix}.R2    = {format_vector(s['R2'])};")
            psnr_lines.append(f"{prefix}.PSNR2 = {format_vector(s['PSNR2'])};")
            psnr_lines.append("")
        psnr_lines.append("")

    psnr_out_path = OUTPUT_DIR / "matlab_data_psnr.txt"
    with open(psnr_out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(psnr_lines).strip() + "\n")
    print(f"[OK] Saved PSNR MATLAB data to: {psnr_out_path}")

    # 2. SSIM MATLAB block
    ssim_lines = []
    for c in classes_data:
        c_id = c["class_id"]
        ssim_lines.append(f"% --- {c['class_name']} ---")
        ssim_lines.append(f"classes({c_id}).className = '{c['class_name']}';")
        ssim_lines.append(f"classes({c_id}).sequences = struct();")
        for s in c["sequences"]:
            s_id = s["seq_id"]
            prefix = f"classes({c_id}).sequences({s_id})"
            ssim_lines.append(f"{prefix}.name  = '{s['name']}';")
            ssim_lines.append(f"{prefix}.R1    = {format_vector(s['R1'])};")
            ssim_lines.append(f"{prefix}.SSIM1 = {format_vector(s['SSIM1'])};")
            ssim_lines.append(f"{prefix}.R2    = {format_vector(s['R2'])};")
            ssim_lines.append(f"{prefix}.SSIM2 = {format_vector(s['SSIM2'])};")
            ssim_lines.append("")
        ssim_lines.append("")

    ssim_out_path = OUTPUT_DIR / "matlab_data_ssim.txt"
    with open(ssim_out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(ssim_lines).strip() + "\n")
    print(f"[OK] Saved SSIM MATLAB data to: {ssim_out_path}")

    # 3. VMAF MATLAB block
    vmaf_lines = []
    for c in classes_data:
        c_id = c["class_id"]
        vmaf_lines.append(f"% --- {c['class_name']} ---")
        vmaf_lines.append(f"classes({c_id}).className = '{c['class_name']}';")
        vmaf_lines.append(f"classes({c_id}).sequences = struct();")
        for s in c["sequences"]:
            s_id = s["seq_id"]
            prefix = f"classes({c_id}).sequences({s_id})"
            vmaf_lines.append(f"{prefix}.name  = '{s['name']}';")
            vmaf_lines.append(f"{prefix}.R1    = {format_vector(s['R1'])};")
            vmaf_lines.append(f"{prefix}.VMAF1 = {format_vector(s['VMAF1'])};")
            vmaf_lines.append(f"{prefix}.R2    = {format_vector(s['R2'])};")
            vmaf_lines.append(f"{prefix}.VMAF2 = {format_vector(s['VMAF2'])};")
            vmaf_lines.append("")
        vmaf_lines.append("")

    vmaf_out_path = OUTPUT_DIR / "matlab_data_vmaf.txt"
    with open(vmaf_out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(vmaf_lines).strip() + "\n")
    print(f"[OK] Saved VMAF MATLAB data to: {vmaf_out_path}")

    # 4. Combined MATLAB block with all metrics (R, PSNR, SSIM, VMAF)
    all_lines = []
    for c in classes_data:
        c_id = c["class_id"]
        all_lines.append(f"% --- {c['class_name']} ---")
        all_lines.append(f"classes({c_id}).className = '{c['class_name']}';")
        all_lines.append(f"classes({c_id}).sequences = struct();")
        for s in c["sequences"]:
            s_id = s["seq_id"]
            prefix = f"classes({c_id}).sequences({s_id})"
            all_lines.append(f"{prefix}.name  = '{s['name']}';")
            all_lines.append(f"{prefix}.R1    = {format_vector(s['R1'])};")
            all_lines.append(f"{prefix}.PSNR1 = {format_vector(s['PSNR1'])};")
            all_lines.append(f"{prefix}.SSIM1 = {format_vector(s['SSIM1'])};")
            all_lines.append(f"{prefix}.VMAF1 = {format_vector(s['VMAF1'])};")
            all_lines.append(f"{prefix}.R2    = {format_vector(s['R2'])};")
            all_lines.append(f"{prefix}.PSNR2 = {format_vector(s['PSNR2'])};")
            all_lines.append(f"{prefix}.SSIM2 = {format_vector(s['SSIM2'])};")
            all_lines.append(f"{prefix}.VMAF2 = {format_vector(s['VMAF2'])};")
            all_lines.append("")
        all_lines.append("")

    all_out_path = OUTPUT_DIR / "matlab_data_all.txt"
    with open(all_out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(all_lines).strip() + "\n")
    print(f"[OK] Saved Combined MATLAB data to: {all_out_path}")

    print("\n" + "=" * 80)
    print("  PREVIEW: PSNR MATLAB Block")
    print("=" * 80)
    print("\n".join(psnr_lines[:25]))
    print("...")


if __name__ == "__main__":
    main()

