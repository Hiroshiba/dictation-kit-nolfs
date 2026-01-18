#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

CHUNK_SIZE="50m"

TARGET_FILES=(
    "model/dnn/binhmm.SID"
    "model/dnn/hmmdefs.SID.gz"
    "model/dnn/logicalTri"
    "model/dnn/logicalTri.bin"
    "model/lang_m/bccwj.60k.bingram"
    "model/lang_m/bccwj.60k.tri.arpa.gz"
)

for file in "${TARGET_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "Splitting: $file"
        split -b "$CHUNK_SIZE" "$file" "${file}.part."
        rm "$file"
        echo "  -> Done"
    else
        echo "Skipping (not found or already split): $file"
    fi
done

echo "All files have been split."
