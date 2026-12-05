#!/usr/bin/env python3
"""
compute_bitrate.py

Parses a VTM (VVC) encoder log and recomputes the sequence bitrate under the
assumption that a neural model (e.g. ConvLSTM) predicts the *last* frame of
every GOP instead of the encoder actually coding it -- so that frame's bits
are removed from the stream before the bitrate is recalculated.

Convention used (matches the request):
  - GOP size 8  -> model predicts POC 7, 15, 23, 31, ...   (POC % 8 == 7)
  - GOP size 4  -> model predicts POC 3, 7, 11, 15, ...    (POC % 4 == 3)
  In general, for GOP size G, the predicted frames are POC % G == G - 1.

The per-frame bitrate that VTM reports at the bottom of the log is:
    Bitrate (kbps) = (TotalBits / TotalFrames) * FrameRate / 1000
The frame rate isn't printed in this log, so it's back-derived from the
reported Total Frames / Bitrate / TotalBits (summed from the per-POC lines),
then reused to compute the "new" bitrate after removing the predicted
frames' bits.

Usage (standalone):
    Just edit the CONFIG values below and run:
        python3 compute_bitrate.py

Importable functions used by collect_and_format_metrics.py:
    parse_log(path)                              -> frames, total_frames, reported_bitrate
    derive_frame_rate(bits, frames, br)          -> fps
    predicted_pocs(all_pocs, gop)               -> list of POCs
"""

import re
import sys


# ============================== CONFIG ==================================
# Path to the VTM encoder log / summary text file.
LOGFILE = "/Users/emonchowdhury/Desktop/WQVGA(gop8) 2/ClassA/encoded/Traffic_2560x1600_30_C_416x240/QP_37/encode.log"

# GOP size(s) to evaluate. Use a single int (e.g. 8) or a list (e.g. [4, 8]).
GOP_SIZES = [8]

# Frame rate (fps). Set to a number (e.g. 50) to force it.
# Set to None to auto-derive it from the log's reported bitrate/bits/frames.
FRAME_RATE = None
# ==========================================================================


FRAME_RE = re.compile(r"POC\s+(\d+)\s+.*?\)\s+(\d+)\s+bits")
SUMMARY_RE = re.compile(
    r"^\s*(\d+)\s+a\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s*$",
    re.MULTILINE,
)


def parse_log(path):
    text = open(path, "r", errors="ignore").read()

    frames = {}  # poc -> bits
    for poc_str, bits_str in FRAME_RE.findall(text):
        frames[int(poc_str)] = int(bits_str)

    if not frames:
        sys.exit("No per-frame 'POC ... bits' lines found in the log.")

    m = SUMMARY_RE.search(text)
    if not m:
        sys.exit("Could not find the summary line (Total Frames / Bitrate / PSNR).")

    total_frames = int(m.group(1))
    reported_bitrate = float(m.group(2))  # kbps, as printed by VTM

    return frames, total_frames, reported_bitrate


def derive_frame_rate(total_bits, total_frames, reported_bitrate_kbps):
    # reported_bitrate = (total_bits / total_frames) * frame_rate / 1000
    return reported_bitrate_kbps * 1000.0 * total_frames / total_bits


def predicted_pocs(all_pocs, gop):
    return sorted(p for p in all_pocs if p % gop == gop - 1)


def main():
    logfile = LOGFILE
    gops = GOP_SIZES if isinstance(GOP_SIZES, (list, tuple)) else [GOP_SIZES]

    frames, total_frames, reported_bitrate = parse_log(logfile)
    total_bits = sum(frames.values())

    if len(frames) != total_frames:
        print(f"Warning: parsed {len(frames)} frame lines but summary says "
              f"Total Frames = {total_frames}. Proceeding with parsed frames.\n", file=sys.stderr)

    frame_rate = FRAME_RATE if FRAME_RATE else derive_frame_rate(
        total_bits, total_frames, reported_bitrate
    )

    print(f"Parsed frames        : {len(frames)}")
    print(f"Total bits (encoded) : {total_bits}")
    print(f"\n*** Reported bitrate     : {reported_bitrate:.4f} kbps ***\n")
    print(f"Derived frame rate   : {frame_rate:.4f} fps")
    print()

    all_pocs = sorted(frames.keys())

    for gop in gops:
        pred = predicted_pocs(all_pocs, gop)
        pred_bits = sum(frames[p] for p in pred)
        new_total_bits = total_bits - pred_bits
        new_bitrate = (new_total_bits / total_frames) * frame_rate / 1000.0
        savings_pct = 100.0 * (reported_bitrate - new_bitrate) / reported_bitrate

        print(f"--- GOP size {gop} (model predicts POC % {gop} == {gop - 1}) ---")
        print(f"  Predicted POCs      : {pred}")
        print(f"  Bits saved          : {pred_bits} bits ({pred_bits/total_bits*100:.2f}% of stream)")
        print(f"  New total bits      : {new_total_bits}")
        print(f"\n*** Reported bitrate     : {reported_bitrate:.4f} kbps ***\n")
        print(f"  \n*** New bitrate         : {new_bitrate:.4f} kbps ***\n")
        print(f"  Bitrate reduction   : {savings_pct:.2f}%  (vs original {reported_bitrate:.4f} kbps)")
        print()


if __name__ == "__main__":
    main()
