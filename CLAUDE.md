# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

---

## Project Overview

**The Official Monsters** is an animated mockumentary series featuring plush monsters running a scam call center disguised as an "official" agency. The project combines:
- Mockumentary format (The Office meets analog horror)
- AI-generated animation using Higgsfield Popcorn
- Jazzy musical elements (Little Shop of Horrors style)
- Plush-creature character designs with horror-comedy tone

**Format**: Single-cam animated series, ~18 beats per cold open across 5 "POP" segments

---

## Project Structure

```
Office_Monsters/
├── Documentation/              # Project documentation and guides
│   ├── Project_Bible.pdf      # Master project bible
│   ├── Budget/                # Budget planning and tracking
│   │   └── production_budget.md
│   ├── Style_Guide/           # Visual and audio style requirements
│   │   └── visual_audio_style.md
│   └── Workflow/              # Production pipeline documentation
│       └── production_pipeline.md
│
├── Characters/                 # Character-specific assets
│   ├── Bubbles/               # Customer Care - reference images & videos
│   ├── Grimothy/              # Manager - reference images & videos
│   ├── Fang/                  # Sales Closer - reference images & videos
│   ├── Clawrence/             # IT Demon - reference images & videos
│   ├── Lucinda/               # HR Director - reference images & videos
│   └── Ensemble/              # Group shots and crew images
│
├── Episodes/                   # Episode production files
│   ├── Episode_01_Cold_Open/  # Cold open footage and renders
│   │   ├── *.mp4              # Generated animation files
│   │   └── *.png              # Character renders and stills
│   └── Templates/             # Episode planning templates
│       └── episode_template.md
│
├── Assets/                     # Production assets
│   ├── Audio/                 # Sound files and music
│   │   ├── Office_Monsters.wav   # Theme song (master)
│   │   └── Office_Monsters.mp3   # Theme song (distribution)
│   ├── Video/                 # Video project files
│   │   └── *.xml              # Edit project files
│   ├── Images/                # Miscellaneous images and stills
│   └── Prompts/               # AI generation prompts
│       └── character_prompts.md
│
├── Production/                 # Active production files
│   ├── Intro_Sequences/       # Character introduction animations
│   ├── Beats/                 # Individual beat renders
│   └── POPs/                  # POP segment renders
│
├── Scripts/                    # Utility scripts
│   ├── README.md              # Script documentation
│   └── utilities/             # Development automation
│       ├── convert_audio.sh
│       ├── extract_stills.sh
│       └── batch_rename.sh
│
└── CLAUDE.md                   # This file
```

### Directory Organization

- **Documentation/**: All project planning, budgets, style guides, and workflow docs
- **Characters/**: Per-character reference images, videos, and assets organized by name
- **Episodes/**: Episode-specific production files and templates
- **Assets/**: Centralized audio, video, image, and prompt storage
- **Production/**: Active production renders (POPs, beats, intro sequences)
- **Scripts/**: Utility scripts for media conversion and asset management
- Media files follow naming convention: `{character/scene_description}_{timestamp}.{ext}`
- High-quality versions marked with `_Precise_Starlight_Quality` suffix

---

## Core Characters

### Main Cast (5 Characters)

1. **BUBBLES** (Customer Care)
   - White plush furry creature, oversized headset
   - Too-happy smile, enormous glossy eyes
   - Personality: Manipulation masked as customer service
   - Reference files: `Characters/Bubbles/`

2. **GRIMOTHY** (Manager)
   - Gray tired plush ghoul, crooked tie
   - Corporate die-hard, sunken glossy eyes
   - Personality: Believes scams = "strategic confusion extraction"
   - Reference files: `Characters/Grimothy/`

3. **FANG** (Sales Closer)
   - Plush vampire aesthetic, crimson tie
   - Smooth, charming, sharp fangs
   - Personality: Sells anything to anyone
   - Reference files: `Characters/Fang/`

4. **CLAWRENCE** (IT Demon)
   - Plush cyber-furry demon, cables stitched into arms
   - Glowing eyes, monitors everywhere
   - Personality: Nervous, overworked, brilliant
   - Reference files: `Characters/Clawrence/`

5. **LUCINDA** (HR Director)
   - Elegant furry plush monster, dark business suit
   - Calm, polite, deadly smile
   - Personality: Resolves conflict by "archiving emotions forever"
   - Reference files: `Characters/Lucinda/`

---

## Production Workflow

### Animation Pipeline (Higgsfield Popcorn)

The series uses **Higgsfield Popcorn** format - AI video generation organized into "POP" segments:

**Cold Open Structure (5 POPs, 18 beats total):**
- **POP:01** - Grainy handheld POV office walk, title card overlay
- **POP:02** - Corner turn revealing Bubbles typing, phone rings
- **POP:03** - Button tap, ring transforms to jazz hold music, close-up
- **POP:04** - On-Hold Chorus sings from the music
- **POP:05** - Bubbles faces camera: "They think they called the official number." *Wink.*

### Key Beat Examples
- Beat 1: Static liminal office shot
- Beat 6: Camera turns corner
- Beat 9: Phone ring begins
- Beat 12: Close-up on Bubbles' face
- Beat 17: Bubbles delivers line
- Beat 18: Wink + jazz music → SMASH CUT TO TITLE

### Visual Style Requirements

**Mandatory Elements:**
- Plush fur texture with soft glow
- Big glossy eyes
- Wide cute-but-unnerving smiles
- Fluorescent office lighting (with flicker effects)
- Beige cubicle environments
- Analog horror aesthetic (grainy, VHS-style)
- Mockumentary camera: zooms, jitters, lens-aware moments

**Camera Work:**
- Handheld POV for realism
- Awkward zooms when characters notice camera
- Documentary-style framing
- Fluorescent flicker for atmosphere

### Audio Style Requirements

**Music Elements:**
- Jazz doo-wop chorus (Little Shop of Horrors style)
- Trap drum underlay (145 BPM)
- Vinyl crackle texture
- Fluorescent buzzing ambience
- Deadpan comedic dialogue delivery

**Theme Song Structure:**
- Under 55 words for Udio.ai compatibility
- Jazzy horror comedy vibe
- Office ambience layered in
- Cute-creepy monster narrator tone

---

## Asset Generation

### Character Image Prompts (Midjourney v7)

All character prompts should include:
- `--ar 16:9 --v 7 --style raw`
- `--chaos 8` to `--chaos 50` (depending on character energy)
- Base prompt structure: `[plush monster description] + [office setting] + analog horror mockumentary realism`

**Example (Bubbles):**
```
bubbly pastel plush monster receptionist with glossy eyes, wide cute sharp-
tooth smile, oversized headset, sticky notes everywhere, fluorescent cubicle
lighting, analog horror mockumentary realism, soft fur glow --ar 16:9 --v 7 --
style raw --chaos 9 --stylize 50
```

### Character Animation Prompts

Each character has signature intro animation:
- **Bubbles**: Fast typing, cheerful swivel, headset bobbing, cute wave, too-wide grin, fluorescent flicker
- **Grimothy**: Walks with papers, freezes seeing camera, awkward smile, eye twitch, papers slide off
- **Fang**: Slow swivel, adjusts tie, red eyes glow, fangy smirk, lights flicker, jazzy chord
- **Clawrence**: Frantic typing, monitors glitch, cables spark, paranoid stare into camera
- **Lucinda**: Lifts head slowly, glowing eyes, polite unsettling smile, smooth dolly-in

---

## File Naming Conventions

**Video Files:**
- `{scene_description}_{timestamp}.mp4` - Standard quality
- `{scene_description}_Precise_Starlight_Quality.mp4` - High quality render
- Beat-specific: `Beat_{number}_{timestamp}.mp4`

**Audio Files:**
- `Office_Monsters.wav` - Master audio (uncompressed)
- `Office_Monsters.mp3` - Distribution format

**Images:**
- Character references: `{character_description}.jpeg`
- Named characters: `{CHARACTER_NAME}*.jpeg`
- Generated stills: `{description}_{timestamp}.Still{number}.jpg`

---

## Development Commands

### Utility Scripts

The project includes several utility scripts in `Scripts/utilities/` for common tasks:

**Convert audio formats:**
```bash
./Scripts/utilities/convert_audio.sh -i Assets/Audio/theme.wav
./Scripts/utilities/convert_audio.sh -i music.mp3 -o music.wav
```

**Extract stills from video:**
```bash
./Scripts/utilities/extract_stills.sh -i video.mp4 -t 00:00:05
./Scripts/utilities/extract_stills.sh -i animation.mp4 -t 10 -o frame.jpg
```

**Batch rename files:**
```bash
./Scripts/utilities/batch_rename.sh -d ./renders -p Episode_01_POP -e mp4
```

See `Scripts/README.md` for full documentation.

### Asset Management

**Find all character references:**
```bash
# Search for specific character assets
find Characters/ -type f -iname "*bubbles*"
find Characters/Grimothy/ -type f
```

**List all high-quality renders:**
```bash
find Episodes/ -name "*Precise_Starlight_Quality.mp4"
```

**Find all episode assets:**
```bash
ls -lh Episodes/Episode_01_Cold_Open/
```

---

## Production Budget & Tools

### AI Tools Stack
- **Higgsfield Popcorn**: Video generation (~$100 for pilot)
- **Midjourney v7**: Character design & stills
- **Suno.ai/Udio.ai**: Theme music & chorus ($30/mo)
- **manus.ai**: Script assistance ($39/mo)
- **Tripo.ai**: 3D model generation ($30/mo)
- **Spline AI**: 3D web assets ($19/mo)

### Target Budget
- **MVP Budget**: ~$2,246 (full production)
- **Low-Budget**: ~$1,020-$1,100 (reduced scope)
- **Professional**: $4,800-$6,200 (with voice actors, sound mixing)

See `Documentation/Budget/production_budget.md` for detailed breakdown.

---

## Workflow Best Practices

### When Working on Animations

1. **Reference the Master Bible**: Check `Documentation/Project_Bible.pdf` for character personalities and visual requirements
2. **Maintain Continuity**: Use existing character images in `Characters/{CharacterName}/` folders as style references
3. **Follow Beat Structure**: Cold opens must follow 18-beat, 5-POP format (see `Documentation/Workflow/production_pipeline.md`)
4. **Audio Sync**: Theme music is 145 BPM - time visual beats accordingly
5. **Check Style Guide**: Review `Documentation/Style_Guide/visual_audio_style.md` before generating assets

### When Adding New Characters

1. Generate Midjourney prompt following `Assets/Prompts/character_prompts.md` format
2. Create intro animation with signature movement
3. Add reference images to `Characters/{NewCharacterName}/` folder
4. Generate both standard and high-quality video renders
5. Update character roster in this file and project bible

### When Organizing Assets

- Store character files in `Characters/{CharacterName}/` directories
- Save episode renders to `Episodes/Episode_{XX}_{Title}/`
- Maintain both quality versions of renders (_Precise_Starlight_Quality suffix for high quality)
- Use descriptive filenames with timestamps
- Reference `Characters/Ensemble/` for crew/group shots

### When Starting a New Episode

1. Copy `Episodes/Templates/episode_template.md` to new episode folder
2. Fill out beat sheet and POP structure
3. Generate character references from `Characters/` folders
4. Follow production pipeline in `Documentation/Workflow/production_pipeline.md`
5. Use utility scripts in `Scripts/utilities/` for media processing

---

## Series Tone & Style Guide

**Tone Balance:**
- The Office (mockumentary awkwardness)
- Chappelle's Show / Key & Peele (sharp comedy)
- Analog horror (unsettling atmosphere)
- Little Shop of Horrors (musical narrator elements)

**Core Premise:**
Hidden department runs scam call center disguised as "official" agency. They act like heroes but are chaos wrapped in corporate politeness.

**Key Themes:**
- Corporate absurdity
- Cute-creepy aesthetic contrast
- Deadpan horror-comedy
- Mockumentary self-awareness
- Musical narrator commentary

---

## Episode Structure Template

**Cold Open Format:**
1. Liminal office establishing shot (grainy, analog)
2. POV camera movement through cubicles
3. Character reveal moment
4. Inciting incident (phone call, interaction)
5. Musical chorus element
6. Character-to-camera line
7. Smash cut to title

**Runtime**: ~60-90 seconds per cold open

---

## Important Notes

- **All animations use plush-style characters** - avoid realistic human features
- **Fluorescent lighting is essential** to the analog horror aesthetic
- **Jazz chorus acts as narrator** - treat like Greek chorus commenting on action
- **Characters are lens-aware** - they notice the documentary camera
- **Beige office environment** is intentional contrast to colorful monsters
