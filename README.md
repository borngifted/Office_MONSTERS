# The Official Monsters

An animated mockumentary series featuring plush monsters running a scam call center disguised as an "official" agency.

**Format**: Mockumentary | Analog Horror | Comedy
**Style**: The Office + Little Shop of Horrors + Analog Horror
**Runtime**: 60-90 second cold opens, 18-beat structure

---

## Quick Start

### For Claude Code Users
See **[CLAUDE.md](CLAUDE.md)** for complete development guidance and project structure.

### For Humans
This project uses AI-generated animation (Higgsfield Popcorn) to create a unique horror-comedy series about plush monsters working in a corporate scam call center.

---

## Project Structure

```
Office_Monsters/
├── Documentation/       # Project bible, budgets, style guides, workflows
├── Characters/          # Per-character reference images and videos
├── Episodes/            # Episode production files and templates
├── Assets/              # Audio, video, images, and generation prompts
├── Production/          # Active renders (POPs, beats, intro sequences)
└── Scripts/             # Utility scripts for media processing
```

### Key Files

- **CLAUDE.md** - Complete development guide for AI assistants
- **Documentation/Project_Bible.pdf** - Master project documentation
- **Documentation/Style_Guide/visual_audio_style.md** - Visual and audio requirements
- **Documentation/Workflow/production_pipeline.md** - Production workflow
- **Assets/Prompts/character_prompts.md** - AI generation prompts
- **Episodes/Templates/episode_template.md** - Episode planning template

---

## Characters

1. **Bubbles** (Customer Care) - Too-happy manipulator
2. **Grimothy** (Manager) - Corporate ghoul
3. **Fang** (Sales) - Charming vampire salesman
4. **Clawrence** (IT) - Nervous cyber-demon
5. **Lucinda** (HR) - Elegant conflict resolver

All characters stored in `Characters/{Name}/` with reference images and videos.

---

## Production Workflow

### Episode Creation (5 Steps)

1. **Plan** - Use `Episodes/Templates/episode_template.md`
2. **Generate** - Create POPs using Higgsfield Popcorn (5 POPs per episode)
3. **Audio** - Generate music with Suno/Udio (145 BPM jazz doo-wop)
4. **Edit** - Assemble POPs, sync audio, add effects
5. **Export** - Render final episode (60-90 seconds)

See `Documentation/Workflow/production_pipeline.md` for details.

---

## Tools & Budget

### AI Tools Stack
- **Higgsfield Popcorn** - Video generation
- **Midjourney v7** - Character designs
- **Suno/Udio** - Music generation
- **manus.ai** - Script assistance
- **Tripo.ai** - 3D models
- **Spline AI** - Interactive 3D

### Budget
- **MVP**: ~$2,246 (full production)
- **Low-Budget**: ~$1,020 (reduced scope)
- **Professional**: $4,800-$6,200 (with voice actors)

See `Documentation/Budget/production_budget.md` for breakdown.

---

## Development Commands

### Utility Scripts

```bash
# Convert audio formats
./Scripts/utilities/convert_audio.sh -i theme.wav

# Extract video stills
./Scripts/utilities/extract_stills.sh -i video.mp4 -t 00:00:05

# Batch rename files
./Scripts/utilities/batch_rename.sh -d ./renders -p Episode_01 -e mp4
```

See `Scripts/README.md` for full documentation.

---

## Style Guide

### Visual Requirements
- Plush fur texture with soft glow
- Big glossy eyes
- Fluorescent office lighting (with flicker)
- Beige cubicle environments
- Analog horror aesthetic (grainy, VHS-style)
- Mockumentary camera (zooms, jitters)

### Audio Requirements
- Jazz doo-wop chorus (145 BPM)
- Trap drum underlay
- Vinyl crackle texture
- Fluorescent buzzing ambience
- Deadpan comedic dialogue

See `Documentation/Style_Guide/visual_audio_style.md` for complete requirements.

---

## Episode Structure

### Cold Open Format (18 Beats → 5 POPs)

1. **POP:01** (Beats 1-3) - Liminal office establishing shot
2. **POP:02** (Beats 4-8) - Character reveal, inciting incident
3. **POP:03** (Beats 9-13) - Visual transformation, close-ups
4. **POP:04** (Beats 14-16) - Musical chorus element
5. **POP:05** (Beats 17-18) - Character-to-camera payoff

**Total Runtime**: 60-90 seconds

---

## Getting Started

### 1. Review Documentation
```bash
# Read project bible
open Documentation/Project_Bible.pdf

# Review style guide
cat Documentation/Style_Guide/visual_audio_style.md

# Check production workflow
cat Documentation/Workflow/production_pipeline.md
```

### 2. Explore Characters
```bash
# View character references
ls -R Characters/

# Check character prompts
cat Assets/Prompts/character_prompts.md
```

### 3. Start New Episode
```bash
# Copy template
cp Episodes/Templates/episode_template.md Episodes/Episode_02_New_Episode/

# Edit beat sheet and plan episode
```

### 4. Generate Assets
- Use prompts from `Assets/Prompts/character_prompts.md`
- Generate POPs with Higgsfield Popcorn
- Create music with Suno/Udio (145 BPM)

### 5. Assemble Episode
- Use DaVinci Resolve or similar editor
- Follow pipeline in `Documentation/Workflow/production_pipeline.md`
- Export to `Episodes/Episode_{XX}/FINAL/`

---

## File Organization

### Naming Conventions
- **Video**: `{description}_{timestamp}.mp4`
- **High Quality**: `{description}_Precise_Starlight_Quality.mp4`
- **Audio**: `{title}.wav` (master), `{title}.mp3` (distribution)
- **Images**: `{character}_{description}.jpeg`

### Directory Structure
- **Characters/** - Organized by character name
- **Episodes/** - Organized by episode number
- **Assets/** - Organized by type (Audio, Video, Images, Prompts)
- **Production/** - Active production files
- **Documentation/** - All planning and reference docs

---

## Contributing

When adding new content:

1. Follow naming conventions
2. Store files in appropriate directories
3. Update `Assets/Prompts/` with generation prompts
4. Maintain both standard and high-quality renders
5. Update character roster if adding characters
6. Document in `CLAUDE.md` for future reference

---

## License & IP

**The Official Monsters** is an original IP.
- Trademark filings planned (see `Documentation/Budget/`)
- Character designs and prompts stored in `Assets/Prompts/`
- NFT deployment planned for characters and episodes

---

## Support

- Project Bible: `Documentation/Project_Bible.pdf`
- Style Guide: `Documentation/Style_Guide/`
- Workflow: `Documentation/Workflow/`
- Budget: `Documentation/Budget/`
- Scripts Help: `Scripts/README.md`
- Development Guide: `CLAUDE.md`

---

**Series Premise**: A hidden department of plush monsters runs a scam call center disguised as an "official" agency. They act like heroes but are chaos wrapped in corporate politeness.

**Tone**: Cute-creepy mockumentary with jazz musical elements and analog horror aesthetics.
# Office_MONSTERS
