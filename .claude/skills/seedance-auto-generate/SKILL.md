---
name: seedance-auto-generate
description: Generate an AI video on Higgsfield using the official Higgsfield MCP. Use when the user provides an image and wants to create a video from it on Higgsfield. Triggers on "generate a video", "create a seedance video", "make a video on higgsfield", "auto-generate video", or any video generation request. Uses mcp__higgsfield__* tools directly — no browser automation.
version: 2.0.0
---

# Higgsfield Video Generation via MCP

Generates videos directly via the official Higgsfield MCP — no browser, no Playwright.

---

## Available Sub-Skills (Prompt Generators)

This skill is the **generation engine**. For the best possible prompt, first invoke a style sub-skill:

### Creative Styles
| Skill | Style |
|---|---|
| `/01-cinematic` | Film quality — dramatic lighting, depth of field, anamorphic |
| `/02-3d-cgi` | 3D render — Pixar, Unreal Engine, ray tracing |
| `/03-cartoon` | 2D animation — cel-shaded, hand-drawn, flat vector |
| `/04-comic-to-video` | Animate comics — manga, webtoons, storyboards |
| `/05-fight-scenes` | Combat — martial arts, chase scenes, action |
| `/08-anime-action` | Japanese animation — shonen, mecha, magical girl |

### Commercial & Marketing
| Skill | Style |
|---|---|
| `/06-motion-design-ad` | Software/SaaS — app promos, UI animation, tech demos |
| `/07-ecommerce-ad` | Product ads — fashion, beauty, TikTok Shop, unboxing |
| `/09-product-360` | Turntable — multi-angle product reveal, hero shots |
| `/11-social-hook` | Viral — TikTok, Reels, scroll-stopping hooks |
| `/12-brand-story` | Brand narrative — origin story, founder, mission |

### Industry-Specific
| Skill | Style |
|---|---|
| `/10-music-video` | Beat-synced — performance, lyric video, concert visuals |
| `/13-fashion-lookbook` | Fashion — model walks, outfit showcase, runway |
| `/14-food-beverage` | Food — restaurant, recipe, food ASMR |
| `/15-real-estate` | Property — tours, architecture, interior design |

---

## Model Selection

| Model | Best For | Identifier |
|---|---|---|
| Seedance 2.0 | Temporal stability, compositable sequences | `seedance_2_0` |
| Cinema Studio 3.5 | Multi-shot, commercials, native audio | `cinema_studio_3_5` |
| Sora 2 | Hero shots, cinematic depth | `sora_2` |
| WAN 2.6 | Camera movement, per-frame direction | `wan_2_6` |
| Kling 3.0 | Dialogue, lip-sync, UGC, talking heads | `kling_3_0` |
| Minimax Hailuo 02 | Fast iterations, everyday content | `minimax_hailuo_02` |
| Google Veo 3.1 | Epic scale, crowd shots, nature | `veo_3_1` |

**Default**: Seedance 2.0 — best temporal stability and compositable output.

---

## Default Settings

| Setting | Default | Options |
|---|---|---|
| Duration | 8s | 4s, 8s, 15s |
| Ratio | 9:16 | 9:16, 16:9, 1:1, 4:3 |
| Resolution | 720p | 720p, 1080p |

---

## Generation Flow

1. **Select model** from table above (or use decision tree from `/higgsfield`)
2. **Craft or receive prompt** — invoke a sub-skill above for the best prompt
3. **Get reference image URL** — from Higgsfield asset library or user-provided URL
4. **Confirm settings** — duration, ratio, resolution
5. **Ask user for confirmation** before first generation (costs credits)
6. **Call Higgsfield MCP** video generation tool:
   - `model`: model identifier
   - `prompt`: the crafted prompt (include `@image1` to reference the input image)
   - `image_url`: URL of the reference image (if image-to-video)
   - `duration`: `8` (default)
   - `ratio`: `9:16` (default)
   - `quality`: `720p` (default)
7. **Poll status** every 10s until `completed`
8. **Report** the video URL to the user

---

## Seedance 2.0 Input Specs

| Input | Format | Limit |
|---|---|---|
| Image | jpeg, png, webp, bmp, tiff | Up to 9, each < 30MB |
| Video | mp4, mov | Up to 3, each < 50MB |
| Audio | mp3, wav | Up to 3, each < 15MB |
| Output | Video | 4–15s, 720p, with sound |

Reference in prompt: `@image1` `@video1` `@audio1`

---

## Prompt Rules

- Always include `@image1` when using an image reference
- Specify shot structure upfront: "3-shot sequence: [A], [B], [C]"
- Include camera movement: dolly, tracking, crane, handheld, Steadicam
- Bracket VFX: `[explosion: orange plasma]`
- Add audio design: "ambient: café sounds, music: soft jazz at 80BPM"
- Anchor quality: "ARRI ALEXA 35, 24fps, 2.39:1 anamorphic, film grain"

---

## Pipeline Integration

1. `/ugc-hot-girl` → generates UGC character prompt
2. `/higgsfield-image-auto` → generates the character image
3. `/seedance-auto-generate` ← you are here → generates video from image
