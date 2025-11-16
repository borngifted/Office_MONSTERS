# Office_MONSTERS - Compressed Proxies

This is a compressed, GitHub-friendly version of The Official Monsters project.

## What's in this folder?

This folder contains:
- **Compressed proxy videos** (H.265/HEVC, CRF 28) - ~95% smaller than originals
- All documentation, scripts, and audio files
- Complete project structure

## File Reduction

| Category | Original Size | Proxy Size | Savings |
|----------|--------------|------------|---------|
| **Video Files** | ~1.1 GB | ~49 MB | **95%** |
| **Other Assets** | ~5 MB | ~5 MB | 0% |
| **Total** | ~1.1 GB | ~54 MB | **95%** |

## Proxy Video Quality

- **Codec**: H.265 (HEVC / libx265)
- **CRF**: 28 (good quality, small size)
- **Preset**: fast
- **Audio**: Copied without re-encoding
- **Suffix**: Files end with `_proxy.mp4`

## Original Files Location

The original high-quality files remain in the parent directory:
- `Episodes/Episode_01_Cold_Open/` - Full quality episode renders
- `Characters/` - Full quality character animations
- `Production/` - Full quality production assets

## Usage

### For Collaboration
Upload this `Proxies` folder to GitHub for:
- Version control and collaboration
- Sharing with team members
- Remote storage of project structure

### For Production
Use the original full-quality files in the parent directory for:
- Final rendering and editing
- High-quality exports
- Master footage storage

## Regenerating Proxies

To recreate proxies from original files:

```bash
cd ../  # Go to project root
./Scripts/utilities/create_proxies.sh
```

To compress specific folders:

```bash
./Scripts/utilities/compress_mp4.sh -d Episodes/Episode_01_Cold_Open --crf 28 --preset fast
```

---

**The Official Monsters** - An animated mockumentary series
