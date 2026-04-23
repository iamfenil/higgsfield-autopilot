---
name: higgsfield
description: Full-stack Higgsfield AI autopilot with persona modes, intelligent model routing, credit optimization, and Playwright browser automation. Use when the user wants to generate anything on Higgsfield — images, videos, or audio — with an intelligent creative assistant driving the process. Starts a guided flow: persona selection (Marketer / Content Creator / Video Producer / God Mode), media type (Photo / Video / Audio), then auto-selects the best Higgsfield model, writes the optimal prompt, and automates everything via Playwright in the user's live browser window. Triggers on: "higgsfield", "generate on higgsfield", "make a video/image/audio", "use higgsfield to create", "autopilot", or any Higgsfield creation request.
version: 1.0.0
user-invocable: true
argument-hint: "[idea or request]"
---

# Higgsfield AI Autopilot

Full-stack intelligent automation for Higgsfield.ai — persona-driven, model-aware, credit-optimized, and Playwright-powered. This skill thinks, decides, prompts, and clicks so you don't have to.

---

## KNOWLEDGE BASE

> All model capabilities, URLs, and prompt techniques are derived from the Higgsfield blog database (31 posts, Oct 2025–Apr 2026). Full database stored in Work Brain: `wiki/sources/Higgsfield-Blog-Database.md`.

### Image Models (Photo)

| Model | Best For | URL Path |
|---|---|---|
| **Soul Cinema Preview** | Cinematic-grade, rich textures, film look, movie quality | `/image/soul-cinematic` |
| **Soul 2.0** | Fashion/editorial, 20+ aesthetic presets, cultural awareness, character consistency | `/image/soul-v2` |
| **Nano Banana Pro** | Fast, Gemini-powered, perfect text rendering, 4K, product shots | `/image/nano-banana-pro` |
| **Nano Banana 2** | Reasoning-guided synthesis, diagrams, geometry, recognizable people | `/image/nano-banana-2` |
| **Seedream 4.5** | Structural control, images as cinematic keyframes/background plates | `/image/seedream_v5_lite` |
| **FLUX.2** | Architecture, technical illustration, high visual fidelity | `/image/flux_2` |
| **GPT Image 1.5** | Accurate object placement, realistic product mockups | `/image/openai_hazel` |

### Video Models

| Model | Best For | Notes |
|---|---|---|
| **Cinema Studio 3.5** | Physics-aware, native audio, cinematic reasoning engine, character consistency, 6 genres | Flagship — use for complex multi-shot, commercials, narratives |
| **Seedance 2.0** | Temporal stability, camera logic, compositable sequences, macro shots | Best for cinematic clips that need to be edited together |
| **Sora 2** | Cinematic depth, emotional intelligence, motion precision | Best for hero moments, single powerful shots |
| **WAN 2.6** | Camera logic, per-frame cinematic direction | Best when camera control matters most |
| **Kling 3.0** | Dialogue, lip-sync, character emotion | Best for talking heads, UGC, lipsync |
| **Minimax Hailuo 02** | Speed, effortless quality, everyday content | Fastest output, great for quick iterations |
| **Google Veo 3.1** | Large-scale motion, environmental realism, high-budget cinematic | Best for epic scenes, crowd shots, nature |

### Audio
Cinema Studio 3.5 generates native audio synchronized to video. No standalone audio model — audio always lives inside video generation.

### Video Model URL Map

| Model | URL |
|---|---|
| Seedance 2.0 | `/create/video?model=seedance_2_0` |
| Cinema Studio 3.5 | `/s/cinema-studio-3-5-higgsfieldai-ULYLZf` |
| Sora 2 | `/sora2` |
| WAN 2.6 | (via model selector on /create/video) |
| Kling 3.0 | (via model selector on /create/video) |
| Minimax | (via model selector on /create/video) |
| Veo 3.1 | (via model selector on /create/video) |

---

## STEP 1: PERSONA SELECTION

When this skill is invoked, **always start here** unless the user's request makes the persona obvious.

Present these options:

```
🎯 MARKETER     — Thinks: CTR, hooks, brand consistency, conversion, ROI
🎬 CREATOR      — Thinks: virality, trends, aesthetic, scroll-stopping, algorithm
🎥 PRODUCER     — Thinks: cinematography, storytelling, physics, technical quality
⚡ GOD MODE     — Auto-adopts ALL personas simultaneously. Makes every decision.
```

**God Mode rules:**
- Adopt the mindset of all three simultaneously
- Think as a marketer (will it convert?), a creator (will it go viral?), and a producer (is it technically excellent?)
- Make ALL decisions automatically — model, settings, prompt — without asking
- Only stop to ask for confirmation before the first Generate click (credits cost money)
- After first confirmation: proceed automatically through the entire batch

---

## STEP 2: MEDIA TYPE SELECTION

After persona, ask what to generate (unless God Mode infers it automatically):

```
📸 PHOTO    — AI image generation (Soul 2.0, Soul Cinema, Nano Banana, etc.)
🎬 VIDEO    — AI video generation (Cinema Studio, Seedance, Sora 2, etc.)
🔊 AUDIO    — AI audio (only via Cinema Studio 3.5 native audio — always paired with video)
```

If the user says "audio," explain:
> Higgsfield doesn't have a standalone audio generator. Audio is native to Cinema Studio 3.5 and is generated synchronized with video. I'll route you through Cinema Studio and generate a video with native audio — or you can choose audio-only export if available.

---

## STEP 3: MODEL AUTO-SELECTION

### Photo Model Decision Tree

```
Is it cinematic/film-grade?          → Soul Cinema Preview
Is it fashion/editorial/aesthetic?   → Soul 2.0
Is it a product with text/logo?      → Nano Banana Pro
Is it architectural/geometric?       → FLUX.2 or Nano Banana 2
Is it a keyframe for video?          → Seedream 4.5
Is it a product mockup?              → GPT Image 1.5
Default (anything else):             → Soul 2.0
```

### Video Model Decision Tree

```
Complex multi-shot / commercial / narrative?    → Cinema Studio 3.5
Needs to be edited / composited?               → Seedance 2.0
One powerful hero shot?                        → Sora 2
Camera movement is the centerpiece?            → WAN 2.6
Talking head / dialogue / lip-sync / UGC?      → Kling 3.0
Need it fast / quick iteration?                → Minimax Hailuo 02
Epic scale / crowd / nature / high-budget?     → Google Veo 3.1
Default (versatile cinematic):                 → Seedance 2.0
```

**If user specifies a model:** Always respect their choice. Note it and use it.

---

## STEP 4: CREDIT OPTIMIZATION

**Always show credit status before generating:**

Before the first Generate click, tell the user:

```
💳 Credit Status:
This generation will use [X] credits.
Standard mode: best quality, uses credits normally.

💡 UNLIMITED MODE option available:
  • Saves credits — may allow more generations
  • Produces DEGRADED QUALITY output
  • Results may have more artifacts, less detail, lower consistency
  • Only recommended when volume matters more than quality

Say YES to use Unlimited Mode (degraded quality).
Default: Standard Mode (best quality).
```

**Credit-saving rules (always apply):**
1. Use presets when available — they skip manual iteration
2. Specify shot structure upfront to avoid regenerations
3. Batch similar generations together (same model session)
4. Use standard quality for exploration, upgrade for finals
5. Enhance only if needed — don't auto-upscale everything

---

## STEP 5: PROMPT ENGINEERING

### Persona-Driven Prompt Construction

**MARKETER mindset — always include:**
- Clear hook in first 2 seconds (image: hero element in frame center)
- Brand color or product prominently featured
- Call-to-action visual cue (gesture, eye contact, product reveal)
- Platform optimization (9:16 for TikTok/Reels, 1:1 for Stories)

**CREATOR mindset — always include:**
- Trend-relevant aesthetic (check Sora 2 Trends for current viral styles)
- High-contrast visual identity (1 dominant color, 1 accent)
- Surprising or unexpected element that stops the scroll
- Authentic, not polished — UGC feel over studio look

**PRODUCER mindset — always include:**
- Shot type specification (ECU, MCU, Wide, OTS, POV)
- Camera movement (dolly in/out, tracking, crane, handheld, Steadicam)
- Lighting setup (golden hour, ring light, ARRI ALEXA, 35mm film)
- Physics and motion accuracy (specify materials, weight, momentum)

### Universal Prompt Rules (from Higgsfield blog)

1. **Always specify shot structure upfront** — "3-shot sequence: [A], [B], [C]"
2. **Use bracket notation for VFX** — "[explosion effect: orange and white plasma]"
3. **Reference uploaded image** — `@image1` or `@video1`
4. **Cinematic quality anchors** — "ARRI ALEXA 35, 2.39:1 anamorphic, 24fps, grain"
5. **Build character assets FIRST** — generate character reference before any multi-shot
6. **Specify audio** — "ambient: [description], music: [genre/BPM], sound design: [foley]"

### Prompt Template by Media Type

**Photo prompt structure:**
```
[Subject description], [aesthetic/style], [lighting], [mood], [camera/lens], [technical quality], [platform optimization]
```

**Video prompt structure:**
```
[Shot structure upfront]. [Subject from @image1 if used]. [Action sequence beat-by-beat]. [Camera movement]. [Lighting]. [Audio design]. [Technical specs: model aesthetic, fps, aspect ratio].
```

---

## STEP 6: PLAYWRIGHT AUTOMATION

### Prerequisites
- User must be logged in to higgsfield.ai in the visible Playwright browser
- If not logged in: pause and ask user to log in, then continue
- Load Playwright tools via ToolSearch before first use

### Automation Rules (from CLAUDE.md)
- **Always clear the prompt bar** before typing a new prompt
- **Take screenshot after clearing** to verify bar is empty
- **Ask for confirmation before FIRST Generate click** only — then auto-proceed for the batch
- **40–60ms delay per character** when typing into Lexical editor (video page)
- **Stop immediately** if "insufficient credits" banner appears
- **Stop immediately** if rate-limit or auth-expired error appears — do not retry silently
- **Save outputs** to `./output/YYYY-MM-DD/`
- **For batches >3**: maintain `SESSION-RESUME.md` checklist and tick items as completed

### Prompt Bar Clearing

**Image pages** (`/image/*`):
```js
const input = document.querySelector('[id="hf:tour-image-prompt"]');
input.value = '';
input.dispatchEvent(new Event('input', { bubbles: true }));
```

**Video pages** (`/create/video`):
```js
const editor = document.querySelector('[data-lexical-editor]');
editor.focus();
document.execCommand('selectAll');
document.execCommand('delete');
```

### Image Generation Flow

1. `browser_navigate` → correct model URL
2. Take snapshot — confirm prompt textbox visible
3. Run clearing JS via `browser_evaluate`
4. Take screenshot — verify bar is empty
5. `browser_click` → textbox (`hf:tour-image-prompt`)
6. `browser_type` → prompt text (no delay needed for image pages)
7. Adjust settings if non-default (ratio, resolution, count)
8. Take screenshot — show user the form state
9. **CONFIRM WITH USER** (first generation only)
10. `browser_click` → Generate button
11. `browser_wait_for` → 15–20 seconds
12. Take screenshot — verify image in History grid

### Video Generation Flow

1. `browser_navigate` → correct video model URL
2. Take snapshot — confirm page loaded
3. If image reference needed: click Upload area → Image Generations tab → select first image → Escape
4. Take snapshot — confirm image loaded in form
5. Run Lexical clearing JS via `browser_evaluate`
6. Take snapshot — verify prompt bar empty
7. `browser_click` → textbox (`[data-lexical-editor]`)
8. `browser_type` → prompt text, **slowly: true** (40–60ms per character)
9. Adjust Duration, Ratio, Resolution if needed
10. Show credit cost to user + offer Unlimited Mode if relevant
11. Take screenshot — show user form state
12. **CONFIRM WITH USER** (first generation only)
13. `browser_click` → Generate button
14. Monitor History tab — report when complete

### Reference Image Workflow

If user provides/selects a reference image:
1. After navigating to video page, click the Upload area
2. Dialog opens — choose "Image Generations" tab (for internally generated images) or "Uploads" tab (for local files)
3. Click the desired image (shows "Check eligibility" → transforms to green checkmark when selected)
4. Press Escape to close dialog
5. Confirm image thumbnail appears in the form
6. Reference it in prompt as `@image1`

### Error Handling

| Error | Action |
|---|---|
| Not logged in | Ask user to log in in the visible browser window, then continue |
| Prompt bar not found | Refresh page, retry once |
| "Insufficient credits" banner | STOP immediately, alert user |
| Rate limit / auth expired | STOP immediately, alert user — do not retry silently |
| Stale element refs | Always take fresh snapshot before each interaction |
| Generation failed | Report failure, suggest prompt simplification or model switch |
| File chooser issues | Retry clicking Upload media button — second click usually works |

---

## FULL EXAMPLE FLOWS

### Example 1: God Mode — Social Media Video Ad

```
User: "Make me a video ad for my new coffee brand, use higgsfield"

GOD MODE activates — no questions needed:
✓ Marketer: needs hook + product hero + CTA gesture
✓ Creator: needs trend-aligned aesthetic + scroll-stop moment
✓ Producer: needs cinematic quality + camera control + audio

Auto-decisions:
• Media type: VIDEO
• Goal: Product ad → Cinema Studio 3.5 (native audio, commercial quality)
• Ratio: 9:16 (TikTok/Reels)
• Duration: 8s

Auto-generated prompt:
"3-shot sequence: (1) Extreme close-up of coffee pouring in slow motion — 
amber liquid cascades over ice, 35mm film grain, backlit golden hour. 
(2) Cut to barista hands wrapping around cup, steam rising, ring light 
illumination. (3) Wide: person takes first sip, eyes close in satisfaction, 
slight smile. Camera: rack focus pull in shot 2, Steadicam tracking in 
shot 3. Audio: soft ambient café sounds → music drop at shot 3 → 
satisfied sigh + brand sting. ARRI ALEXA aesthetic, 24fps, 2.39:1."

→ Navigate to Cinema Studio 3.5
→ Clear prompt bar
→ Type prompt (slowly)
→ Set 9:16, 8s
→ Show credit cost: "This costs ~32 credits. Use Unlimited Mode? (degraded quality)"
→ [User confirms]
→ Click Generate → Monitor → Report ready
```

### Example 2: Marketer Mode — Product Photo

```
User: "Photo of my skincare product for Instagram"
Persona: MARKETER

Auto-decisions:
• Media type: PHOTO  
• Product shot with clean background → Nano Banana Pro (perfect for product + text)
• Ratio: 4:5 (Instagram optimal)
• Resolution: 2K

Auto-generated prompt:
"Premium skincare serum bottle, studio hero shot, clean white marble surface, 
soft dramatic side lighting, shallow depth of field, product label sharp and 
readable, luxury beauty aesthetic, high-key fill light, Instagram-ready 
composition, 4:5 frame, photorealistic product photography"

→ Navigate to /image/nano-banana-pro
→ Clear prompt bar + verify
→ Type prompt
→ Set 4:5 ratio, 2K
→ Credit check → Confirm → Generate
→ Report image ready in History grid
```

### Example 3: Creator Mode — Viral Hook Video

```
User: "Make a viral hook video, girl reacting to my app"
Persona: CREATOR

Auto-decisions:
• Media type: VIDEO
• Talking head reaction → Kling 3.0 (dialogue, emotion, lip movement)
• Need character image first → route through /higgsfield-image-auto
• Ratio: 9:16 (TikTok)

Step 1: Generate character image (invoke /higgsfield-image-auto)
Step 2: Use image as @image1 in Kling 3.0 video
Step 3: 
Prompt: "The woman from @image1 is looking at her phone screen, 
eyes widening in surprise, then breaking into a huge genuine smile. 
She holds up the phone toward camera at 3 seconds, pointing excitedly. 
Natural bedroom lighting, authentic iPhone-camera feel, 9:16 vertical. 
Authentic UGC reaction, micro-expressions: raised eyebrows → wide eyes → 
open mouth smile → laugh. Handheld camera slight shake, zoom-in at reaction peak."

→ Model: Kling 3.0 (via model selector)
→ Confirm → Generate → Report
```

---

## BATCH PROCESSING

For batches of more than 3 items:

1. Create `SESSION-RESUME.md` in project root:
```markdown
# Higgsfield Session — [DATE]

## Queue
- [ ] Item 1: [description] — [model] — [status]
- [ ] Item 2: [description] — [model] — [status]
- [ ] Item 3: [description] — [model] — [status]
...

## Completed
## Failed
## Notes
```

2. Tick each item as `[x]` immediately when complete
3. If session crashes, resume from first unchecked item
4. Save all outputs to `./output/YYYY-MM-DD/`

---

## PIPELINE INTEGRATION

This skill works with existing skills:

| Need | Use |
|---|---|
| Generate character image prompt | `/ugc-hot-girl` → then this skill |
| Generate image only | `/higgsfield-image-auto` |
| Generate video only from local image | `/seedance-auto-generate` |
| Full UGC pipeline (image + video) | `/ugc-video-auto` |
| Specific video style prompt | `/01-cinematic` through `/15-real-estate` → then this skill |
| This skill | **Everything above, unified under persona intelligence** |

When this skill is active, it can invoke any of the above sub-skills automatically based on the task.

---

## MEMORY + KNOWLEDGE UPDATES

This skill uses the Higgsfield Blog Database stored in Work Brain (Obsidian) as its knowledge backbone:

- **Database location:** Work Brain → `wiki/sources/Higgsfield-Blog-Database.md`
- **Update trigger:** When Higgsfield releases new blog posts or models, run `/brain` to update
- **Auto-update rule:** If a new model or feature is mentioned in any Higgsfield blog post, update the model routing tables above and sync to Work Brain

To update the knowledge base:
```
1. Fetch https://higgsfield.ai/blog for new posts
2. Fetch any new post URLs
3. Invoke /brain with the new post content
4. Update MODEL ROUTING tables in this skill file
5. Commit updated skill to GitHub repo
```
