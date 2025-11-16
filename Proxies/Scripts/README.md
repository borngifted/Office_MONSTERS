# Development Scripts & Utilities

This directory contains utility scripts for **The Official Monsters** production workflow.

---

## Available Scripts

### 1. convert_audio.sh
Converts audio files between WAV and MP3 formats.

**Usage**:
```bash
./utilities/convert_audio.sh -i theme_song.wav
./utilities/convert_audio.sh -i music.mp3 -o music.wav
./utilities/convert_audio.sh -i song.wav -b 192k
```

**Options**:
- `-i`: Input audio file (required)
- `-o`: Output file (optional, auto-generated)
- `-b`: MP3 bitrate (default: 320k)

**Requirements**: ffmpeg

---

### 2. extract_stills.sh
Extracts still frames from video files at specific timestamps.

**Usage**:
```bash
./utilities/extract_stills.sh -i video.mp4 -t 00:00:05
./utilities/extract_stills.sh -i video.mp4 -t 10 -o frame.jpg
./utilities/extract_stills.sh -i animation.mp4 -t 00:01:30 -q 1
```

**Options**:
- `-i`: Input video file (required)
- `-t`: Timestamp - format: HH:MM:SS or SS (required)
- `-o`: Output image file (optional, auto-generated)
- `-q`: Quality 1-31, where 1=best (default: 2)

**Requirements**: ffmpeg

---

### 3. batch_rename.sh
Batch renames files with consistent naming convention.

**Usage**:
```bash
./utilities/batch_rename.sh -d ./renders -p Episode_01_POP -e mp4
./utilities/batch_rename.sh -d ./images -p Grimothy_ref -e jpg
```

**Options**:
- `-d`: Directory containing files (required)
- `-p`: Prefix for new filenames (required)
- `-e`: File extension to target (required)

**Output**: Files renamed as `prefix_001.ext`, `prefix_002.ext`, etc.

---

## Setup

### Make Scripts Executable

Before first use, make scripts executable:

```bash
cd Scripts/utilities
chmod +x convert_audio.sh
chmod +x extract_stills.sh
chmod +x batch_rename.sh
```

### Install Dependencies

All scripts require **ffmpeg**:

```bash
# macOS
brew install ffmpeg

# Ubuntu/Debian
sudo apt install ffmpeg

# Windows (using Chocolatey)
choco install ffmpeg
```

---

## Common Workflows

### Converting Theme Music
```bash
# Convert WAV master to MP3 for distribution
cd /path/to/Office_Monsters
./Scripts/utilities/convert_audio.sh -i Assets/Audio/Office_Monsters.wav
```

### Extracting Character Stills
```bash
# Extract still from character intro video
./Scripts/utilities/extract_stills.sh \
  -i Characters/Bubbles/bubbles_intro.mp4 \
  -t 00:00:03 \
  -o Characters/Bubbles/bubbles_still_001.jpg
```

### Organizing Episode Renders
```bash
# Rename POP renders in sequence
./Scripts/utilities/batch_rename.sh \
  -d Episodes/Episode_01_Cold_Open \
  -p Episode_01_POP \
  -e mp4
```

---

## Troubleshooting

### "Permission denied" error
Make sure scripts are executable:
```bash
chmod +x utilities/*.sh
```

### "ffmpeg: command not found"
Install ffmpeg (see Setup section above)

### Files not found
Check that you're running scripts from the correct directory and using correct paths

---

## Adding New Scripts

When creating new utility scripts:

1. Save to `Scripts/utilities/`
2. Add shebang: `#!/bin/bash`
3. Include usage function with examples
4. Make executable: `chmod +x script_name.sh`
5. Document in this README
6. Follow naming convention: `action_target.sh`

---

## Script Templates

### Basic Template
```bash
#!/bin/bash
# Script description

usage() {
    echo "Usage: $0 [options]"
    echo "Options:"
    echo "  -h    Show this help message"
    exit 1
}

while getopts "h" opt; do
    case $opt in
        h) usage ;;
        *) usage ;;
    esac
done

# Script logic here
```
