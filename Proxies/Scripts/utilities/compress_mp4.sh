#!/bin/bash
# MP4/MOV Compression Utility for The Official Monsters
# Uses H.265 (libx265) to significantly shrink file size while keeping quality.

set -e

usage() {
    echo "Usage: $0 [-d directory] [--crf N] [--preset NAME] [--replace]"
    echo ""
    echo "Options:"
    echo "  -d DIR       Root directory to search (default: current directory)"
    echo "  --crf N      Quality level (default: 23, lower = higher quality, larger file)"
    echo "  --preset P   x265 preset (default: medium, slower = better compression)"
    echo "  --replace    Replace originals with compressed versions once done"
    echo ""
    echo "Examples:"
    echo "  $0 -d Episodes/Episode_01_Cold_Open"
    echo "  $0 -d Production/Intro_Sequences --crf 22"
    echo "  $0 -d Episodes/Episode_01_Cold_Open --crf 23 --preset slow --replace"
    exit 1
}

DIR="."
CRF=23
PRESET="medium"
REPLACE=0

# Parse args
while [[ $# -gt 0 ]]; do
    case "$1" in
        -d)
            DIR="$2"
            shift 2
            ;;
        --crf)
            CRF="$2"
            shift 2
            ;;
        --preset)
            PRESET="$2"
            shift 2
            ;;
        --replace)
            REPLACE=1
            shift 1
            ;;
        -h|--help)
            usage
            ;;
        *)
            echo "Unknown option: $1"
            usage
            ;;
    esac
done

# Check directory
if [ ! -d "$DIR" ]; then
    echo "Error: Directory '$DIR' not found"
    exit 1
fi

# Check ffmpeg
if ! command -v ffmpeg >/dev/null 2>&1; then
    echo "Error: ffmpeg is not installed."
    echo "Install with: brew install ffmpeg"
    exit 1
fi

echo "==========================================="
echo " MP4/MOV Compression Utility"
echo " Directory : $DIR"
echo " Codec     : libx265 (HEVC)"
echo " CRF       : $CRF"
echo " Preset    : $PRESET"
if [ "$REPLACE" -eq 1 ]; then
    echo " Mode      : REPLACE originals after successful compression"
else
    echo " Mode      : KEEP originals (create *_compressed.mp4)"
fi
echo "==========================================="
echo ""

# Find and compress files
find "$DIR" -type f \( -iname "*.mp4" -o -iname "*.mov" \) -print0 | while IFS= read -r -d '' FILE; do
    BASENAME="$(basename "$FILE")"
    DIRNAME="$(dirname "$FILE")"
    OUTPUT="${FILE%.*}_compressed.mp4"

    # If replace mode, use a temp file
    if [ "$REPLACE" -eq 1 ]; then
        OUTPUT="${FILE%.*}_tmp_compressed.mp4"
    fi

    echo ">>> Compressing: $FILE"
    echo "    -> $OUTPUT"

    ffmpeg -y -i "$FILE" -c:v libx265 -preset "$PRESET" -crf "$CRF" -c:a copy "$OUTPUT"

    if [ "$REPLACE" -eq 1 ]; then
        # Only replace if output exists and is non-empty
        if [ -s "$OUTPUT" ]; then
            ORIG_SIZE=$(stat -f%z "$FILE" 2>/dev/null || stat -c%s "$FILE")
            NEW_SIZE=$(stat -f%z "$OUTPUT" 2>/dev/null || stat -c%s "$OUTPUT")
            echo "    Original size: $ORIG_SIZE bytes"
            echo "    New size     : $NEW_SIZE bytes"
            mv "$OUTPUT" "$FILE"
            echo "    Replaced original with compressed file."
        else
            echo "    Compression failed or produced empty file. Keeping original."
            rm -f "$OUTPUT"
        fi
    else
        ORIG_SIZE=$(stat -f%z "$FILE" 2>/dev/null || stat -c%s "$FILE")
        NEW_SIZE=$(stat -f%z "$OUTPUT" 2>/dev/null || stat -c%s "$OUTPUT")
        echo "    Original size: $ORIG_SIZE bytes"
        echo "    New size     : $NEW_SIZE bytes"
    fi

    echo ""
done

echo "✅ Compression complete."
