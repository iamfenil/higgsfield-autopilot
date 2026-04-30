# Higgsfield AI Autopilot — Claude Code Skills

Open-source Claude Code skills for automating [Higgsfield.ai](https://higgsfield.ai) via Playwright browser automation. Generate images, videos, and audio using AI with intelligent persona modes, automatic model routing, and credit optimization.

---

## What This Is

A collection of Claude Code skills (`/higgsfield`, `/seedance-auto-generate`, `/higgsfield-image-auto`, `/ugc-video-auto`, and 15+ prompt-generator sub-skills) that turn Claude into a full Higgsfield autopilot.

**You open Higgsfield in your browser. Claude drives it.**

---

## Features

- **4 Persona Modes** — Marketer, Content Creator, Video Producer, God Mode (auto)
- **Intelligent Model Routing** — auto-selects the best Higgsfield model for your use case
- **Full Playwright Automation** — navigates, clears prompts, types, clicks Generate
- **Credit Optimization** — always shows credit cost, warns before using unlimited/degraded mode
- **15+ Prompt Sub-Skills** — cinematic, ecommerce, anime, fashion, food, real estate, and more
- **Batch Processing** — SESSION-RESUME.md checklist for crash-safe multi-item batches
- **Work Brain Integration** — knowledge base synced to private Obsidian vault

---

## Skills Included

### Core Autopilot
| Skill | What it does |
|---|---|
| `/higgsfield` | **Main skill** — persona selection, model routing, full automation |
| `/higgsfield-image-auto` | Automates image generation on Higgsfield |
| `/seedance-auto-generate` | Automates Seedance 2.0 video generation |
| `/ugc-video-auto` | Full UGC pipeline: image → video end-to-end |
| `/ugc-hot-girl` | Generates UGC character image prompts |

### Video Prompt Generators (Seedance 2.0)
| Skill | Style |
|---|---|
| `/01-cinematic` | Cinematic film — Hollywood, dramatic, depth of field |
| `/02-3d-cgi` | 3D CGI — Pixar, Unreal Engine, photorealistic render |
| `/03-cartoon` | Cartoon & animation — cel-shaded, hand-drawn, flat vector |
| `/04-comic-to-video` | Comic to video — manga, webtoons, sequential art |
| `/05-fight-scenes` | Fight scenes & action — martial arts, combat, chase |
| `/06-motion-design-ad` | Motion design — software SaaS, UI animation, tech demo |
| `/07-ecommerce-ad` | E-commerce — product ads, fashion, beauty, food |
| `/08-anime-action` | Anime — shonen, mecha, magical girl, isekai |
| `/09-product-360` | Product 360 — turntable, multi-angle, product reveal |
| `/10-music-video` | Music video — beat-synced, performance, lyric video |
| `/11-social-hook` | Social hook — TikTok, Reels, scroll-stopping openers |
| `/12-brand-story` | Brand story — origin story, mission video, founder |
| `/13-fashion-lookbook` | Fashion lookbook — model walks, outfit showcase |
| `/14-food-beverage` | Food & beverage — recipe, restaurant, food ASMR |
| `/15-real-estate` | Real estate — property tours, architecture, interior |

---

## Requirements

- [Claude Code](https://claude.ai/code) (CLI, desktop app, or IDE extension)
- A Higgsfield.ai account
- The **Higgsfield MCP** connected in Claude (Settings → Connectors → `https://mcp.higgsfield.ai/mcp`)

---

## Installation

1. Clone this repo:
```bash
git clone https://github.com/iamfenil/higgsfield-autopilot.git
cd higgsfield-autopilot
```

2. Open in Claude Code:
```bash
claude .
```

3. Connect the Higgsfield MCP (one-time setup):
   - Go to Claude Settings → Connectors
   - Add custom connector: `https://mcp.higgsfield.ai/mcp`
   - Authenticate with your Higgsfield account

4. Start creating:
```bash
bash start.sh
```

---

## Quick Start

```
# Start the autopilot
/higgsfield make me a cinematic video of a coffee brand

# Choose your persona when prompted:
# 🎯 Marketer / 🎬 Creator / 🎥 Producer / ⚡ God Mode

# Claude will:
# 1. Select the right model automatically
# 2. Write a professional prompt
# 3. Call the Higgsfield MCP directly (no browser needed)
# 4. Ask for confirmation before using credits
# 5. Poll until complete and return the result URL
```

---

## Model Routing Reference

### Image Models
| Model | Best For |
|---|---|
| Soul Cinema Preview | Cinematic-grade, film textures |
| Soul 2.0 | Fashion, editorial, 20+ aesthetic presets |
| Nano Banana Pro | Products, text, 4K, Gemini-powered |
| FLUX.2 | Architecture, technical illustration |

### Video Models
| Model | Best For |
|---|---|
| Cinema Studio 3.5 | Multi-shot, commercials, native audio |
| Seedance 2.0 | Temporal stability, compositable sequences |
| Sora 2 | Hero shots, cinematic depth |
| Kling 3.0 | Dialogue, lip-sync, UGC, talking heads |
| Minimax Hailuo 02 | Fast iterations, everyday content |

---

## Credit Optimization

The autopilot always:
- Shows credit cost before generating
- Recommends Standard mode (best quality)
- Warns if you choose Unlimited mode (saves credits but produces degraded output)
- Uses presets when available to avoid re-generation loops
- Batches similar generations in the same model session

---

## Prompt Engineering Rules

From Higgsfield's own blog (31 posts analyzed):
1. **Always specify shot structure upfront** — "3-shot sequence: [A], [B], [C]"
2. **Use bracket notation for VFX** — `[explosion: orange plasma]`
3. **Reference uploaded assets** — `@image1` `@video1` `@audio1`
4. **Anchor cinematic quality** — "ARRI ALEXA 35, 35mm, 24fps, film grain"
5. **Build character assets first** — before multi-shot sequences
6. **Insert 40–60ms per character** when typing into the Lexical editor

---

## Contributing

PRs welcome. When adding or updating a skill:
1. Follow the SKILL.md frontmatter format exactly (see any existing skill)
2. Test the automation flow end-to-end before submitting
3. Update the model URL map if Higgsfield changes their routing
4. Add new blog-derived knowledge to the prompt engineering section

---

## License

MIT — free to use, fork, and modify.

---

## Acknowledgements

Built on top of:
- [Higgsfield.ai](https://higgsfield.ai) — the AI video/image platform
- [Claude Code](https://claude.ai/code) — Anthropic's CLI for Claude
- [Playwright MCP](https://github.com/microsoft/playwright-mcp) — browser automation
