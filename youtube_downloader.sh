#!/bin/bash
# YouTube Downloader Script - merged video + audio
# Updated: handles long filenames and Unicode safely

# Check for yt-dlp
if ! command -v yt-dlp &> /dev/null; then
    echo "yt-dlp not found! Install it with: pipx install yt-dlp"
    exit 1
fi

# Check for ffmpeg
if ! command -v ffmpeg &> /dev/null; then
    echo "ffmpeg not found! Installing..."
    sudo apt update && sudo apt install -y ffmpeg
fi

# Ask for YouTube URL if not provided
if [ -z "$1" ]; then
    read -p "Enter YouTube URL: " URL
else
    URL="$1"
fi

# Ask quality choice
echo "Select quality option:"
echo "1) 1K (1080p)"
echo "2) 4K (2160p)"
echo "3) MP3 (Audio only)"
read -p "Enter choice [1-3]: " CHOICE

# Create dated folder
FOLDER="YT_$(date '+%Y-%m-%d_%H-%M-%S')"
mkdir -p "$FOLDER"

# Decide format based on user choice
case $CHOICE in
    1)
        FORMAT="bestvideo[height<=1080]+bestaudio/best[height<=1080]"
        AUDIO_OPTS=""
        ;;
    2)
        FORMAT="bestvideo[height>=2160]+bestaudio/best"
        AUDIO_OPTS=""
        ;;
    3)
        FORMAT="bestaudio"
        AUDIO_OPTS="--extract-audio --audio-format mp3"
        ;;
    *)
        echo "Invalid choice! Exiting."
        exit 1
        ;;
esac

# Output template: truncate title to 80 chars, sanitize filenames
OUTPUT="${FOLDER}/%(title).80s.%(ext)s"

# Download video/audio
echo "Downloading into folder: $FOLDER"
yt-dlp -f "$FORMAT" $AUDIO_OPTS --merge-output-format mp4 --no-playlist --restrict-filenames -o "$OUTPUT" "$URL"

echo "✅ Download complete!"
echo "📁 Saved in: $(pwd)/$FOLDER"
