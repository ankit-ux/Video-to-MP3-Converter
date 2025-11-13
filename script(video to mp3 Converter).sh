#!/bin/bash
# Batch convert videos to MP3 using find + ffmpeg + xargs

# Set source folder
SRC_FOLDER="${1:-$(pwd)}"
OUTPUT_FOLDER="$SRC_FOLDER/MP3"
mkdir -p "$OUTPUT_FOLDER"

# Find video files and convert
find "$SRC_FOLDER" -maxdepth 1 -type f \( -iname "*.mp4" -o -iname "*.mkv" -o -iname "*.avi" -o -iname "*.webm" \) -print0 |
xargs -0 -I {} bash -c '
VIDEO="{}"
BASENAME=$(basename "$VIDEO")
MP3_FILE="$0/${BASENAME%.*}.mp3"
echo "Converting: $VIDEO → $MP3_FILE"
ffmpeg -hide_banner -loglevel error -y -i "$VIDEO" -vn -ab 192k -ar 44100 "$MP3_FILE"
' "$OUTPUT_FOLDER"

echo "🎵 All done. MP3 files are in: $OUTPUT_FOLDER"
