# =============================================================================
# Automated VMAF Calculation Pipeline — ConvLSTM GOP-8 Model Evaluation
# =============================================================================
#
# Computes the Video Multi-Method Assessment Fusion (VMAF) metrics using FFmpeg
# libvmaf for all test video sequences across QPs (37, 42, 47, 51).
#
# Evaluation Overview:
#   1. Reference Video : Original uncompressed YUV sequence trimmed to 32 frames (_F32.yuv)
#   2. Baseline Video  : VVC Reconstructed sequence (recon.yuv or C_*.yuv)
#   3. Proposed Video  : Model-enhanced sequence (predicted.yuv or P_*.yuv)
#
# Outputs:
#   - vmaf_vvc.json       : Detailed per-frame VMAF evaluation for VVC baseline
#   - vmaf_proposed.json  : Detailed per-frame VMAF evaluation for Proposed model
#   - summary_vmaf.csv    : Aggregated VMAF summary table across QPs with ΔVMAF gains
#   - detailed_vmaf.csv   : Per-video and per-QP detailed breakdown
#
# Usage:
#   python3 vmaf_calculate.py --force
# =============================================================================

import os
import re
import sys
import json
import subprocess
import pandas as pd
import numpy as np
from pathlib import Path


# =============================================================================
# CONFIGURATION & PATHS
# =============================================================================

BASE_DIR = Path(__file__).resolve().parent

# Root directory containing original uncompressed YUV sequences
ORIG_YUV_ROOT = BASE_DIR

# Directory for reference YUV sequences
ORIG_TRIMMED_ROOT = BASE_DIR

# Root directory containing reconstructed VVC video sequences and proposed model predictions
VVC_RECON_ROOT = BASE_DIR
PROPOSED_ROOT = BASE_DIR

# Output directory for summary and detailed CSV files
OUT_DIR = BASE_DIR / "vmaf_result_all_WQVGA(gop8)"

# QPs to evaluate
QPS = [37, 42, 47, 51]

# Mapping testing class folders to original sequence class folders
CLASS_MAPPING = {
    "ClassA":  "ClassA",
    "ClassA1": "ClassA1",
    "ClassA2": "ClassA2",
    "ClassB":  "ClassB",
    "ClassC":  "ClassC",
    "ClassD":  "ClassD",
}


# =============================================================================
# HELPER FUNCTIONS
# =============================================================================

def parse_video_metadata(name_or_path):
    """
    Extract (width, height, fps) from video name or filename.
    Supports formats like:
      - 'Traffic_2560x1600_30_C_416x240.yuv'       -> 416, 240, 30
      - 'Traffic_2560x1600_30_C_416x240_F32.yuv'   -> 416, 240, 30
      - 'BasketballPass_416x240_50.yuv'             -> 416, 240, 50
    """
    name = Path(name_or_path).stem if isinstance(name_or_path, (str, Path)) else str(name_or_path)

    # Strip frame count / range suffixes if present (e.g. _F32, _F_1_to_32)
    name = re.sub(r"_F\d+$", "", name)
    name = re.sub(r"_F_\d+_to_\d+$", "", name)

    # Format with explicit downsampled resolution suffix '_C_<width>x<height>'
    m_c = re.search(r"_(\d+)x(\d+)_(\d+)_C_(\d+)x(\d+)", name)
    if m_c:
        fps = int(m_c.group(3))
        width = int(m_c.group(4))
        height = int(m_c.group(5))
        return width, height, fps

    # Standard format '<name>_<width>x<height>_<fps>'
    m_std = re.search(r"_(\d+)x(\d+)_(\d+)", name)
    if m_std:
        width = int(m_std.group(1))
        height = int(m_std.group(2))
        fps = int(m_std.group(3))
        return width, height, fps

    raise ValueError(f"Cannot parse resolution and FPS from name: {name}")


def find_orig_yuv(orig_class_dir, video_dir, video_name):
    """
    Finds the original or 32-frame reference YUV file matching `video_name`.
    Searches in `orig_class_dir` (including an 'orgs' subdirectory) or `video_dir`.
    """
    search_dirs = [
        orig_class_dir / "orgs",
        orig_class_dir,
        video_dir / "orgs",
        video_dir,
    ]
    # 1. Prefer existing 32-frame reference (_F32.yuv)
    for s_dir in search_dirs:
        if s_dir.exists():
            f32_exact = s_dir / f"{video_name}_F32.yuv"
            if f32_exact.exists():
                return f32_exact
            for f in sorted(s_dir.glob("*.yuv")):
                if (f.name.startswith(video_name) or video_name.startswith(f.stem)) and "_F32" in f.name:
                    return f

    # 2. Look for general original sequence
    for s_dir in search_dirs:
        if s_dir.exists():
            for f in sorted(s_dir.glob("*.yuv")):
                if (f.name.startswith(video_name) or video_name.startswith(f.stem)) and f.name not in ["recon.yuv", "predicted.yuv"]:
                    return f
    return None


def ensure_trimmed_32_frame_orig(orig_path, trimmed_dir, width, height):
    """
    Ensures a 32-frame reference YUV file exists.
    If orig_path is already trimmed to 32 frames, returns it immediately.
    Otherwise, trims 32 frames from orig_path using byte slicing.
    """
    frame_size_bytes = int(width * height * 1.5)
    expected_32f_bytes = 32 * frame_size_bytes

    # If file already has exactly 32 frames
    if "_F32" in orig_path.name or orig_path.stat().st_size == expected_32f_bytes:
        if orig_path.stat().st_size == expected_32f_bytes:
            return orig_path

    trimmed_dir.mkdir(parents=True, exist_ok=True)
    base_stem = re.sub(r"_F\d+$", "", orig_path.stem)
    output_path = trimmed_dir / f"{base_stem}_F32.yuv"

    if output_path.exists() and output_path.stat().st_size == expected_32f_bytes:
        return output_path

    print(f"  [Trimming Reference] {orig_path.name} -> {output_path.name} (32 frames)...", end=" ", flush=True)

    with open(orig_path, "rb") as f_in:
        raw_32_frames = f_in.read(expected_32f_bytes)

    if len(raw_32_frames) < expected_32f_bytes:
        raise ValueError(f"File {orig_path.name} has only {len(raw_32_frames)} bytes, expected at least {expected_32f_bytes} bytes for 32 frames.")

    with open(output_path, "wb") as f_out:
        f_out.write(raw_32_frames)

    print("OK")
    return output_path


def run_ffmpeg_vmaf(dist_yuv, ref_yuv, width, height, fps, json_path):
    """
    Executes FFmpeg libvmaf filter comparing distorted YUV against reference YUV.
    """
    filter_str = f"libvmaf=log_path={json_path.name}:log_fmt=json"

    cmd = [
        "ffmpeg", "-y",
        "-video_size", f"{width}x{height}",
        "-pix_fmt", "yuv420p",
        "-framerate", str(fps),
        "-i", str(dist_yuv),
        "-video_size", f"{width}x{height}",
        "-pix_fmt", "yuv420p",
        "-framerate", str(fps),
        "-i", str(ref_yuv),
        "-filter_complex", filter_str,
        "-f", "null", "-"
    ]

    res = subprocess.run(
        cmd,
        cwd=json_path.parent,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True
    )

    if res.returncode != 0:
        print(f"\n[FFmpeg ERROR] VMAF execution failed for {dist_yuv.name}:")
        print(res.stdout[:500])
        return False
    return True


def extract_mean_vmaf_score(json_path):
    """
    Parses generated VMAF JSON log to extract the pooled mean VMAF score.
    """
    if not json_path.exists() or json_path.stat().st_size == 0:
        return None
    try:
        with open(json_path, "r", encoding="utf-8") as f:
            data = json.load(f)
        return data["pooled_metrics"]["vmaf"]["mean"]
    except Exception:
        return None


# =============================================================================
# MAIN VMAF PIPELINE
# =============================================================================

def main():
    import argparse
    parser = argparse.ArgumentParser(description="Automated VMAF Calculation Pipeline — GOP-8")
    parser.add_argument("--force", action="store_true", help="Force recomputation of all VMAF scores even if cached")
    args, _ = parser.parse_known_args()
    force_recompute = args.force

    # Force UTF-8 encoding for Windows console output
    if hasattr(sys.stdout, 'reconfigure'):
        sys.stdout.reconfigure(encoding='utf-8')

    print("=" * 80)
    print("  CONVLSTM GOP-8 VMAF METRIC EVALUATION PIPELINE")
    print("=" * 80 + "\n")

    detailed_results = []
    summary_dict = {}

    for testing_class, orig_class in CLASS_MAPPING.items():
        vvc_class_dir = VVC_RECON_ROOT / testing_class
        orig_class_dir = ORIG_YUV_ROOT / orig_class

        if not vvc_class_dir.exists():
            print(f"[WARN] VVC reconstructed class directory not found: {vvc_class_dir}")
            continue

        # Look in 'encoded' directory if present, otherwise direct subdirectories
        encoded_dir = vvc_class_dir / "encoded"
        if encoded_dir.exists():
            video_dirs = sorted([d for d in encoded_dir.iterdir() if d.is_dir() and not d.name.startswith(".")])
        else:
            video_dirs = sorted([d for d in vvc_class_dir.iterdir() if d.is_dir() and not d.name.startswith(".") and d.name not in ["encoded", "orgs"]])

        for video_dir in video_dirs:
            video_name = video_dir.name

            orig_yuv = find_orig_yuv(orig_class_dir, video_dir, video_name)
            if not orig_yuv:
                print(f"[WARN] Missing original sequence for video: {video_name}")
                continue

            try:
                width, height, fps = parse_video_metadata(video_name)
            except ValueError:
                try:
                    width, height, fps = parse_video_metadata(orig_yuv)
                except ValueError as e:
                    print(f"[SKIP] {e}")
                    continue

            # Ensure 32-frame reference YUV is ready
            ref_32_yuv = ensure_trimmed_32_frame_orig(orig_yuv, ORIG_TRIMMED_ROOT / orig_class / "orgs", width, height)

            print(f"\nProcessing Video: {video_name} ({width}x{height} @ {fps}fps)")
            print("-" * 70)

            video_summary = {"Video": video_name}

            for qp in QPS:
                qp_dir = video_dir / f"QP_{qp}"
                if not qp_dir.exists():
                    qp_dir = video_dir / f"QP{qp}"

                vvc_yuv = qp_dir / "recon.yuv"
                if not vvc_yuv.exists():
                    c_candidates = sorted(qp_dir.glob("C_*.yuv"))
                    if c_candidates:
                        vvc_yuv = c_candidates[0]

                proposed_yuv = qp_dir / "predicted.yuv"
                if not proposed_yuv.exists():
                    p_candidates = sorted(qp_dir.glob("P_*.yuv"))
                    if p_candidates:
                        proposed_yuv = p_candidates[0]

                if not vvc_yuv.exists():
                    print(f"  [QP {qp}] Missing VVC Reconstructed YUV: {vvc_yuv}")
                    continue

                if not proposed_yuv.exists():
                    print(f"  [QP {qp}] Missing Proposed YUV: {proposed_yuv}")
                    continue

                if proposed_yuv.stat().st_size == 0:
                    print(f"  [QP {qp}] Proposed YUV is empty (0 bytes): {proposed_yuv}")
                    continue

                # JSON log paths
                vvc_json = qp_dir / "vmaf_vvc.json"
                proposed_json = qp_dir / "vmaf_proposed.json"

                # Compute VVC Baseline VMAF (cached if log already exists and is up-to-date)
                vvc_vmaf = extract_mean_vmaf_score(vvc_json)
                recompute_vvc = force_recompute or (vvc_vmaf is None) or (vvc_json.exists() and vvc_yuv.stat().st_mtime > vvc_json.stat().st_mtime)
                if recompute_vvc:
                    print(f"  QP {qp} | VVC Baseline VMAF ...", end=" ", flush=True)
                    ok_vvc = run_ffmpeg_vmaf(vvc_yuv, ref_32_yuv, width, height, fps, vvc_json)
                    vvc_vmaf = extract_mean_vmaf_score(vvc_json) if ok_vvc else None
                    if vvc_vmaf is not None:
                        print(f"{vvc_vmaf:.2f}")
                    else:
                        print("FAILED")
                else:
                    print(f"  QP {qp} | VVC Baseline VMAF (cached) ... {vvc_vmaf:.2f}")

                # Compute Proposed Model VMAF (cached if log already exists and is up-to-date)
                prop_vmaf = extract_mean_vmaf_score(proposed_json)
                recompute_prop = force_recompute or (prop_vmaf is None) or (proposed_json.exists() and proposed_yuv.stat().st_mtime > proposed_json.stat().st_mtime)
                if recompute_prop:
                    print(f"  QP {qp} | Proposed Model VMAF ...", end=" ", flush=True)
                    ok_prop = run_ffmpeg_vmaf(proposed_yuv, ref_32_yuv, width, height, fps, proposed_json)
                    prop_vmaf = extract_mean_vmaf_score(proposed_json) if ok_prop else None
                    if prop_vmaf is not None:
                        print(f"{prop_vmaf:.2f}")
                    else:
                        print("FAILED")
                else:
                    print(f"  QP {qp} | Proposed Model VMAF (cached) ... {prop_vmaf:.2f}")

                # Store metrics
                if vvc_vmaf is not None and prop_vmaf is not None:
                    delta_vmaf = prop_vmaf - vvc_vmaf

                    detailed_results.append({
                        "Class": testing_class,
                        "Video": video_name,
                        "QP": str(qp),
                        "VVC VMAF": round(vvc_vmaf, 4),
                        "Proposed VMAF": round(prop_vmaf, 4),
                        "ΔVMAF (Gain)": round(delta_vmaf, 4),
                    })

                    video_summary[f"VVC @QP{qp}"] = f"{vvc_vmaf:.2f}"
                    video_summary[f"Proposed @QP{qp}"] = f"{prop_vmaf:.2f}"
                    video_summary[f"ΔVMAF @QP{qp}"] = f"{delta_vmaf:+.2f}"

            # Calculate and append sequence-level Average row to detailed_results
            seq_vvc_scores = [float(video_summary[f"VVC @QP{qp}"]) for qp in QPS if f"VVC @QP{qp}" in video_summary]
            seq_prop_scores = [float(video_summary[f"Proposed @QP{qp}"]) for qp in QPS if f"Proposed @QP{qp}" in video_summary]
            if seq_vvc_scores and seq_prop_scores:
                seq_avg_vvc = np.mean(seq_vvc_scores)
                seq_avg_prop = np.mean(seq_prop_scores)
                seq_avg_delta = seq_avg_prop - seq_avg_vvc
                detailed_results.append({
                    "Class": testing_class,
                    "Video": video_name,
                    "QP": "Average",
                    "VVC VMAF": round(seq_avg_vvc, 4),
                    "Proposed VMAF": round(seq_avg_prop, 4),
                    "ΔVMAF (Gain)": round(seq_avg_delta, 4),
                })

            summary_dict[video_name] = video_summary

    # =========================================================================
    # BUILD SUMMARY REPORT & CALCULATE AVERAGES
    # =========================================================================
    summary_rows = []

    for video_name, data in summary_dict.items():
        vvc_scores = [float(data[f"VVC @QP{qp}"]) for qp in QPS if f"VVC @QP{qp}" in data]
        prop_scores = [float(data[f"Proposed @QP{qp}"]) for qp in QPS if f"Proposed @QP{qp}" in data]

        avg_vvc = np.mean(vvc_scores) if vvc_scores else 0.0
        avg_prop = np.mean(prop_scores) if prop_scores else 0.0
        avg_delta = avg_prop - avg_vvc

        row = {
            "Video": video_name,
            "VVC @QP37": data.get("VVC @QP37", "N/A"),
            "Proposed @QP37": data.get("Proposed @QP37", "N/A"),
            "ΔVMAF @QP37": data.get("ΔVMAF @QP37", "N/A"),

            "VVC @QP42": data.get("VVC @QP42", "N/A"),
            "Proposed @QP42": data.get("Proposed @QP42", "N/A"),
            "ΔVMAF @QP42": data.get("ΔVMAF @QP42", "N/A"),

            "VVC @QP47": data.get("VVC @QP47", "N/A"),
            "Proposed @QP47": data.get("Proposed @QP47", "N/A"),
            "ΔVMAF @QP47": data.get("ΔVMAF @QP47", "N/A"),

            "VVC @QP51": data.get("VVC @QP51", "N/A"),
            "Proposed @QP51": data.get("Proposed @QP51", "N/A"),
            "ΔVMAF @QP51": data.get("ΔVMAF @QP51", "N/A"),

            "Avg VVC": f"{avg_vvc:.2f}",
            "Avg Proposed": f"{avg_prop:.2f}",
            "Overall ΔVMAF": f"{avg_delta:+.2f}",
        }
        summary_rows.append(row)

    if summary_rows:
        # Calculate Overall Averages across all videos
        overall_row = {"Video": "Overall Average"}
        for qp in QPS:
            v_vvc = [float(r[f"VVC @QP{qp}"]) for r in summary_rows if r[f"VVC @QP{qp}"] != "N/A"]
            v_prop = [float(r[f"Proposed @QP{qp}"]) for r in summary_rows if r[f"Proposed @QP{qp}"] != "N/A"]
            m_vvc = np.mean(v_vvc) if v_vvc else 0.0
            m_prop = np.mean(v_prop) if v_prop else 0.0
            overall_row[f"VVC @QP{qp}"] = f"{m_vvc:.2f}"
            overall_row[f"Proposed @QP{qp}"] = f"{m_prop:.2f}"
            overall_row[f"ΔVMAF @QP{qp}"] = f"{(m_prop - m_vvc):+.2f}"

        all_vvc = [float(r["Avg VVC"]) for r in summary_rows]
        all_prop = [float(r["Avg Proposed"]) for r in summary_rows]
        m_all_vvc = np.mean(all_vvc) if all_vvc else 0.0
        m_all_prop = np.mean(all_prop) if all_prop else 0.0
        overall_row["Avg VVC"] = f"{m_all_vvc:.2f}"
        overall_row["Avg Proposed"] = f"{m_all_prop:.2f}"
        overall_row["Overall ΔVMAF"] = f"{(m_all_prop - m_all_vvc):+.2f}"

        summary_rows.append(overall_row)

    if detailed_results:
        seq_avg_rows = [r for r in detailed_results if r.get("QP") == "Average"]
        if seq_avg_rows:
            overall_vvc = np.mean([r["VVC VMAF"] for r in seq_avg_rows])
            overall_prop = np.mean([r["Proposed VMAF"] for r in seq_avg_rows])
            overall_delta = overall_prop - overall_vvc
            detailed_results.append({
                "Class": "Overall",
                "Video": "Overall Average",
                "QP": "Average",
                "VVC VMAF": round(overall_vvc, 4),
                "Proposed VMAF": round(overall_prop, 4),
                "ΔVMAF (Gain)": round(overall_delta, 4),
            })

    df_summary = pd.DataFrame(summary_rows)
    df_detailed = pd.DataFrame(detailed_results)

    # Output to Console (safely formatted)
    print("\n" + "=" * 80)
    print("  SUMMARY OF VMAF METRICS")
    print("=" * 80)
    print(df_summary.to_string(index=False))
    print("=" * 80 + "\n")

    # Save to CSV (utf-8 encoded)
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    summary_csv = OUT_DIR / "summary_vmaf.csv"
    detailed_csv = OUT_DIR / "detailed_vmaf.csv"

    df_summary.to_csv(summary_csv, index=False, encoding="utf-8-sig")
    df_detailed.to_csv(detailed_csv, index=False, encoding="utf-8-sig")

    print(f"[VMAF COMPLETE] Saved results to:")
    print(f"  - {summary_csv}")
    print(f"  - {detailed_csv}")


if __name__ == "__main__":
    main()
