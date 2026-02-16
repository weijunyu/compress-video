#!/bin/bash
#
# compress-video.sh — Compress video files using ffmpeg (H.264, CRF 28).
# Called by the "Compress Video" Automator Quick Action.
# Can also be run directly: ./compress-video.sh video1.mp4 video2.mp4
#

set -uo pipefail

# Locate ffmpeg
if [ -x /opt/homebrew/bin/ffmpeg ]; then
    FFMPEG=/opt/homebrew/bin/ffmpeg
elif [ -x /usr/local/bin/ffmpeg ]; then
    FFMPEG=/usr/local/bin/ffmpeg
elif command -v ffmpeg &> /dev/null; then
    FFMPEG=$(command -v ffmpeg)
else
    osascript -e 'display notification "ffmpeg not found. Install it with: brew install ffmpeg" with title "Compress Video" subtitle "Error"'
    exit 1
fi

notify() {
    osascript -e "display notification \"$1\" with title \"Compress Video\" subtitle \"$2\""
}

for f in "$@"; do
    [ -f "$f" ] || continue

    dir=$(dirname "$f")
    base=$(basename "$f")
    ext="${base##*.}"
    name="${base%.*}"

    # Derive output filename, avoiding collisions
    output="${dir}/${name}_compressed.${ext}"
    if [ -e "$output" ]; then
        counter=2
        while [ -e "${dir}/${name}_compressed_${counter}.${ext}" ]; do
            counter=$((counter + 1))
        done
        output="${dir}/${name}_compressed_${counter}.${ext}"
    fi

    notify "Compressing ${base}..." "In Progress"

    if "$FFMPEG" -i "$f" -c:v libx264 -crf 28 -preset fast -c:a aac -b:a 128k -y "$output" 2>/dev/null; then
        orig_size=$(stat -f%z "$f" 2>/dev/null || echo 0)
        new_size=$(stat -f%z "$output" 2>/dev/null || echo 0)
        if [ "$orig_size" -gt 0 ]; then
            pct=$(( (orig_size - new_size) * 100 / orig_size ))
            notify "Saved $(basename "$output") — ${pct}% smaller" "Done"
        else
            notify "Saved $(basename "$output")" "Done"
        fi
    else
        notify "Failed to compress ${base}" "Error"
    fi
done
