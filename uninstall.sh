#!/bin/bash
#
# uninstall.sh — Remove the "Compress Video" Quick Action and helper script.
# Usage: bash uninstall.sh
#
set -euo pipefail

rm -rf "$HOME/Library/Services/Compress Video.workflow"
echo "Removed Quick Action  ← ~/Library/Services/Compress Video.workflow"

rm -f "$HOME/.local/bin/compress-video.sh"
echo "Removed script        ← ~/.local/bin/compress-video.sh"

echo ""
echo "Done! Compress Video has been uninstalled."
