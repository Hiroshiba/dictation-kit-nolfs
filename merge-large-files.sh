#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

TARGET_FILES=(
    "model/dnn/binhmm.SID"
    "model/dnn/hmmdefs.SID.gz"
    "model/dnn/logicalTri"
    "model/dnn/logicalTri.bin"
    "model/lang_m/bccwj.60k.bingram"
    "model/lang_m/bccwj.60k.tri.arpa.gz"
)

for file in "${TARGET_FILES[@]}"; do
    if [ -f "${file}.part.aa" ]; then
        echo "Merging: $file"
        cat "${file}.part."* > "$file"
        rm "${file}.part."*
        echo "  -> Done"
    else
        echo "Skipping (not split or already merged): $file"
    fi
done

echo "All files have been merged."
