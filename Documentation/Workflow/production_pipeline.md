# Production Pipeline & Workflow

**The Official Monsters** - Complete Production Workflow

---

## Overview: Higgsfield Popcorn 5-POP, 18-Beat Structure

Each cold open follows a strict structure:
- **5 POP segments** (major scene divisions)
- **18 total beats** (individual shots/moments)
- **60-90 seconds** total runtime
- **145 BPM** musical timing

---

## Production Stages

### 1. PRE-PRODUCTION

#### Script Development
1. Write episode outline (3-5 page beat sheet)
2. Create character interaction map
3. Identify comedy moments and escalation points
4. Script dialogue (deadpan, corporate tone)
5. Plan musical chorus moments

**Tools**: manus.ai for script assistance

#### Visual Planning
1. Generate character references (Midjourney)
2. Create storyboard for 18 beats
3. Plan camera movements (POV, zooms, reveals)
4. Identify lighting needs (flicker moments, glows)

**Output**: Storyboard PDF, beat-by-beat shot list

---

### 2. ASSET GENERATION

#### Character Images (Midjourney v7)
```bash
# Use prompts from Assets/Prompts/character_prompts.md
# Standard parameters: --ar 16:9 --v 7 --style raw
```

**File naming**: `{character}_{description}_{date}.png`
**Save to**: `Characters/{CharacterName}/`

#### Music & Audio (Suno/Udio)
1. Generate theme music (145 BPM, jazzy doo-wop trap)
2. Create chorus vocals for episode
3. Generate hold music variants
4. Export WAV (master) and MP3 (distribution)

**Save to**: `Assets/Audio/`

#### 3D Assets (Tripo.ai, Spline)
1. Convert character images to 3D models
2. Create office environment props
3. Export for web (Spline) or animation (FBX/OBJ)

**Save to**: `Assets/3D/` (if created)

---

### 3. ANIMATION PRODUCTION

#### Higgsfield Popcorn Workflow

**Step 1: Plan 5 POPs**
Each POP = 3-4 beats combined into single generation

| POP | Beats | Description | Duration |
|-----|-------|-------------|----------|
| 01  | 1-3   | Office establishing, POV walk, title card | 12-15s |
| 02  | 4-8   | Corner turn, character reveal, typing, phone rings | 15-20s |
| 03  | 9-13  | Button tap, ring → music, close-up, transformation | 15-20s |
| 04  | 14-16 | Musical chorus sings, stylized moment | 10-12s |
| 05  | 17-18 | Character-to-camera, wink, smash cut | 8-10s |

**Step 2: Write Popcorn Prompts**
```
POP:01
Grainy handheld POV office walk, fluorescent flicker, cubicles stretch into
darkness, analog horror mockumentary, title card overlay "DEPARTMENT OF
OFFICIAL SERVICES", beige and gray tones, VHS aesthetic

POP:02
Camera turns corner revealing BUBBLES (white plush monster, huge eyes,
headset) typing at desk, phone begins ringing, she pauses and looks up,
fluorescent lighting, mockumentary framing, analog film grain

[Continue for all 5 POPs]
```

**Step 3: Generate in Higgsfield**
- Upload reference images (character stills)
- Input POP prompt
- Generate 3-5 variants per POP
- Select best take

**Step 4: Export**
- Standard quality: MP4
- High quality: Request Precise_Starlight_Quality render
- Save to: `Production/POPs/Episode_{XX}/POP_{01-05}.mp4`

---

### 4. POST-PRODUCTION

#### Assembly
1. Import all 5 POPs into editing software (DaVinci Resolve)
2. Arrange in sequence (POP:01 → POP:05)
3. Trim transitions between POPs for flow
4. Total runtime check: 60-90 seconds

#### Audio Mix
1. Import theme music (145 BPM master)
2. Sync musical beats to visual beats
3. Add office ambience layer:
   - Fluorescent buzz (constant -30dB)
   - Keyboard typing
   - Phone rings
   - Hold music (when applicable)
4. Balance dialogue (if present) at -6dB
5. Master to -14 LUFS for streaming

#### Visual Effects & Grade
1. Apply analog horror filter:
   - VHS grain overlay
   - Chromatic aberration (subtle)
   - Fluorescent color tint (green/yellow)
2. Add flicker effects to lights
3. Color grade for beige/gray office tones
4. Add title cards and graphics
5. Export final master

**Save to**: `Episodes/Episode_{XX}_Cold_Open/FINAL/`

---

### 5. DELIVERY & DISTRIBUTION

#### File Formats
- **YouTube/Streaming**: MP4, H.264, 1080p, -14 LUFS
- **Archive Master**: ProRes 422 HQ, 4K if available
- **Social Media**:
  - Vertical (9:16) cuts for TikTok/Reels
  - Square (1:1) for Instagram feed

#### Metadata
- Title: "The Official Monsters - Episode {XX}: {Title}"
- Description: Character introductions, scam premise tease
- Tags: mockumentary, animated comedy, office horror, plush monsters
- Thumbnail: Character close-up with fluorescent glow

---

## Beat-by-Beat Template (18 Beats)

### Episode: ________________

| Beat | POP | Duration | Shot Description | Action | Audio |
|------|-----|----------|------------------|--------|-------|
| 1 | 01 | 3s | Wide office shot | Static, liminal | Fluorescent buzz |
| 2 | 01 | 4s | POV walk forward | Camera moves | Footsteps, ambience |
| 3 | 01 | 5s | Title card appears | Text overlay | Music sting |
| 4 | 02 | 3s | Continue walk | Turn corner | Ambience |
| 5 | 02 | 2s | Wide: character desk | Reveal character | Typing sounds |
| 6 | 02 | 4s | Medium: character typing | Character action | Keyboard clicks |
| 7 | 02 | 3s | Close: phone | Phone rings | Ring tone begins |
| 8 | 02 | 3s | Character looks up | Reaction | Ring continues |
| 9 | 03 | 2s | Close: hand reaches | Button press | Click |
| 10 | 03 | 3s | Phone button tap | Press down | Ring → music |
| 11 | 03 | 4s | Ring transforms | Audio transform | Jazz hold music |
| 12 | 03 | 4s | Close-up: face | Character smiles | Hold music |
| 13 | 03 | 2s | Detail: eyes | Unsettling glow | Music continues |
| 14 | 04 | 4s | Stylized moment | Abstract/musical | Chorus begins |
| 15 | 04 | 4s | Chorus visual | Musical element | "Somebody's callin'" |
| 16 | 04 | 4s | Return to character | Back to reality | Chorus fades |
| 17 | 05 | 5s | Character to camera | Direct address | Dialogue: "{line}" |
| 18 | 05 | 3s | Wink + smash cut | Final moment | Music sting → cut |

**Total**: ~60 seconds

---

## Quality Checklist

### Before Final Export

- [ ] All 5 POPs rendered in high quality
- [ ] Audio synced to 145 BPM musical grid
- [ ] Fluorescent flicker effects added
- [ ] Analog grain/VHS filter applied
- [ ] Color graded (beige office, pastel characters)
- [ ] Office ambience layer present throughout
- [ ] Character eyes have glossy glow
- [ ] Plush fur texture visible
- [ ] Mockumentary camera feel (jitter, zooms)
- [ ] Musical chorus properly mixed
- [ ] Dialogue (if any) clearly audible
- [ ] Title card legible and styled
- [ ] Runtime: 60-90 seconds
- [ ] Audio levels: -14 LUFS master
- [ ] No clipping or distortion
- [ ] Files backed up in multiple locations

---

## Revision Process

### If POP Generation Fails
1. **Revise prompt**: Add more specific visual details
2. **Upload better reference**: Use clearer character images
3. **Split beat**: If too complex, divide into 2 POPs
4. **Adjust chaos**: Lower `--chaos` for more control

### If Audio Doesn't Sync
1. **Check BPM**: Ensure music is exactly 145 BPM
2. **Manually align**: Use visual waveform in editor
3. **Re-generate music**: Request Udio/Suno re-render
4. **Time-stretch**: Use DAW to adjust without pitch change

### If Style Feels Off
1. **Check style guide**: Review visual_audio_style.md
2. **Reference Episode 01**: Match established look
3. **Adjust color grade**: More beige, less saturation
4. **Add more grain**: Increase analog horror feel
5. **Refine character**: Ensure plush aesthetic maintained

---

## Episode Production Timeline

### Typical 1-Week Schedule

**Day 1-2**: Pre-production
- Script and beat planning
- Character image generation
- Storyboard creation

**Day 3-4**: Production
- Higgsfield POP generation (5 POPs)
- Music generation (Suno/Udio)
- Multiple takes and selections

**Day 5-6**: Post-production
- Editing and assembly
- Audio mixing
- VFX and color grading

**Day 7**: Delivery
- Final export
- Quality check
- Upload and metadata

---

## File Organization During Production

```
Episodes/Episode_{XX}_{Title}/
├── 01_Script/
│   ├── beat_sheet.md
│   └── dialogue.txt
├── 02_References/
│   ├── character_stills/
│   └── storyboard.pdf
├── 03_POPs/
│   ├── POP_01_v1.mp4
│   ├── POP_01_v2.mp4
│   ├── POP_01_FINAL.mp4
│   └── [... all POPs ...]
├── 04_Audio/
│   ├── music_master.wav
│   ├── chorus.wav
│   ├── ambience.wav
│   └── mix_final.wav
├── 05_Edit/
│   ├── project_file.drp
│   └── renders/
└── FINAL/
    ├── Episode_{XX}_Master.mov (ProRes)
    ├── Episode_{XX}_YouTube.mp4
    └── Episode_{XX}_Social.mp4
```
