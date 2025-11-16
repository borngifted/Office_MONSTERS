#!/bin/bash
# Video Still Extraction Utility for The Official Monsters
# Extracts frames from video files at specific timestamps

usage() {
    echo "Usage: $0 [-i input_video] [-t timestamp] [-o output_image] [-q quality]"
    echo ""
    echo "Options:"
    echo "  -i    Input video file (MP4, MOV, etc.)"
    echo "  -t    Timestamp (format: HH:MM:SS or SS)"
    echo "  -o    Output image file (optional, auto-generated if not specified)"
    echo "  -q    Quality 1-31 (1=best, 31=worst, default: 2)"
    echo ""
    echo "Examples:"
    echo "  $0 -i video.mp4 -t 00:00:05                  # Extract at 5 seconds"
    echo "  $0 -i video.mp4 -t 10 -o frame.jpg           # Extract at 10s to frame.jpg"
    echo "  $0 -i animation.mp4 -t 00:01:30 -q 1         # Best quality at 1m30s"
    exit 1
}

# Default values
QUALITY="2"
OUTPUT=""
TIMESTAMP=""

# Parse arguments
while getopts "i:t:o:q:h" opt; do
    case $opt in
        i) INPUT="$OPTARG" ;;
        t) TIMESTAMP="$OPTARG" ;;
        o) OUTPUT="$OPTARG" ;;
        q) QUALITY="$OPTARG" ;;
        h) usage ;;
        *) usage ;;
    esac
done

# Check if input file and timestamp are provided
if [ -z "$INPUT" ] || [ -z "$TIMESTAMP" ]; then
    echo "Error: Input file and timestamp required"
    usage
fi

# Check if input file exists
if [ ! -f "$INPUT" ]; then
    echo "Error: Input file '$INPUT' not found"
    exit 1
fi

# Get filename without extension
FILENAME="${INPUT%.*}"
BASENAME=$(basename "$FILENAME")

# Auto-generate output filename if not specified
if [ -z "$OUTPUT" ]; then
    # Clean timestamp for filename (remove colons)
    CLEAN_TIME=$(echo "$TIMESTAMP" | tr ':' '_')
    OUTPUT="${BASENAME}_${CLEAN_TIME}.jpg"
fi

# Check if ffmpeg is installed
if ! command -v ffmpeg &> /dev/null; then
    echo "Error: ffmpeg is not installed"
    echo "Install with: brew install ffmpeg"
    exit 1
fi

# Extract frame
echo "Extracting frame from: $INPUT"
echo "Timestamp: $TIMESTAMP"
echo "Output: $OUTPUT"

ffmpeg -ss "$TIMESTAMP" -i "$INPUT" -vframes 1 -q:v "$QUALITY" "$OUTPUT"

if [ $? -eq 0 ]; then
    echo "Frame extracted successfully: $OUTPUT"
else
    echo "Extraction failed"
    exit 1
fi
