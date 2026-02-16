#!/bin/bash
#
# install.sh — Install the "Compress Video" Quick Action and helper script.
# Usage: bash install.sh
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Install the helper script
mkdir -p "$HOME/.local/bin"
cp "$SCRIPT_DIR/compress-video.sh" "$HOME/.local/bin/compress-video.sh"
chmod +x "$HOME/.local/bin/compress-video.sh"
echo "Installed compress-video.sh → ~/.local/bin/compress-video.sh"

# Install the Quick Action
rm -rf "$HOME/Library/Services/Compress Video.workflow"
cp -R "$SCRIPT_DIR/Compress Video.workflow" "$HOME/Library/Services/"
echo "Installed Quick Action  → ~/Library/Services/Compress Video.workflow"

echo ""
echo "Done! Right-click a video in Finder → Quick Actions → Compress Video"
