#!/bin/bash
# Audio Conversion Utility for The Official Monsters
# Converts between WAV and MP3 formats

usage() {
    echo "Usage: $0 [-i input_file] [-o output_file] [-b bitrate]"
    echo ""
    echo "Options:"
    echo "  -i    Input audio file (WAV or MP3)"
    echo "  -o    Output audio file (optional, auto-generated if not specified)"
    echo "  -b    Bitrate for MP3 (default: 320k)"
    echo ""
    echo "Examples:"
    echo "  $0 -i theme_song.wav                    # Convert to MP3 at 320k"
    echo "  $0 -i music.mp3 -o music.wav            # Convert MP3 to WAV"
    echo "  $0 -i song.wav -b 192k                  # Convert to MP3 at 192k"
    exit 1
}

# Default values
BITRATE="320k"
OUTPUT=""

# Parse arguments
while getopts "i:o:b:h" opt; do
    case $opt in
        i) INPUT="$OPTARG" ;;
        o) OUTPUT="$OPTARG" ;;
        b) BITRATE="$OPTARG" ;;
        h) usage ;;
        *) usage ;;
    esac
done

# Check if input file is provided
if [ -z "$INPUT" ]; then
    echo "Error: Input file required"
    usage
fi

# Check if input file exists
if [ ! -f "$INPUT" ]; then
    echo "Error: Input file '$INPUT' not found"
    exit 1
fi

# Get file extension
EXT="${INPUT##*.}"
FILENAME="${INPUT%.*}"

# Auto-generate output filename if not specified
if [ -z "$OUTPUT" ]; then
    if [ "$EXT" = "wav" ] || [ "$EXT" = "WAV" ]; then
        OUTPUT="${FILENAME}.mp3"
    else
        OUTPUT="${FILENAME}.wav"
    fi
fi

# Check if ffmpeg is installed
if ! command -v ffmpeg &> /dev/null; then
    echo "Error: ffmpeg is not installed"
    echo "Install with: brew install ffmpeg"
    exit 1
fi

# Perform conversion
echo "Converting: $INPUT -> $OUTPUT"

if [[ "$OUTPUT" == *.mp3 ]]; then
    # Convert to MP3
    ffmpeg -i "$INPUT" -b:a "$BITRATE" "$OUTPUT"
else
    # Convert to WAV
    ffmpeg -i "$INPUT" "$OUTPUT"
fi

if [ $? -eq 0 ]; then
    echo "Conversion successful: $OUTPUT"
else
    echo "Conversion failed"
    exit 1
fi
