A macOS Finder Quick Action that compresses video files using ffmpeg.

Right-click any video file in Finder → **Quick Actions → Compress Video**. You may be prompted to allow ffmpeg access to your folder.

### What it does

- Compresses using H.264 (CRF 28, `fast` preset) with AAC audio at 128kbps
- Outputs `filename_compressed.mp4` in the same folder
- Avoids overwriting existing files (appends `_2`, `_3`, etc.)
- Shows macOS notifications for progress and completion (with % size reduction)

### Prerequisites

```bash
brew install ffmpeg
```

### Install

```bash
bash install.sh
```

This installs two things:
- `~/.local/bin/compress-video.sh` — the compression script
- `~/Library/Services/Compress Video.workflow` — the Finder Quick Action

### Uninstall

```bash
bash uninstall.sh
```
