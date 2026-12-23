# Step 7b: Video Prompts (Seedance)

**Progress: Step 7 of 8** — Next: Deliver

## STEP GOAL

Emit **one Seedance 2.0 / Higgsfield prompt per clip** (≤ 6 clips) with per-clip 2s hooks and shared Brand Kit visuals.

## Reference

- `11-social-hook` — 2-second hook, 9:16, scroll-stopper structure
- `data/instagram-carousel-specs.md` — max 6 clips
- Seedance limits: ≤ 9 img, ≤ 3 vid, ≤ 3 audio, ≤ 12 total **across the whole pack**

## Sequence

### 1. Asset budget (document in artifact)

Before prompts, append:

```markdown
### Asset budget (carousel pack)
- Clips: {N}
- Images: {count}
- Video refs: {count}
- Audio: {count}
- Total: {sum} (must be ≤ 12)
```

### 2. Per-clip prompts

For each clip `01..N`, append:

```markdown
### Clip {NN} — {Role}: {title}

**Duration:** {4–15s, prefer 6–10s for middle clips; clip 1 can be 4–6s hook}

**Hook (0.0s–2.0s):** {literal opening visual + line}

**Prompt:**
{Full Seedance narrative prompt: camera, subject, lighting using Brand Kit colors, motion, audio cue if any}

**On-screen text (if any):** "{verbatim}" in first 2s

**Brand kit carry:** primary {#hex}, accent {#hex}, typography mood {from kit}
```

Clip 1: strongest hook (question, stat, pattern interrupt).
Final clip: CTA motion + brand signature (logo moment, product hero, or direct address).

### 3. Cross-clip continuity

State in each prompt what must match clip 1 (palette, wardrobe, set, grading).

### 4. Self-check

- Each clip ≤ 15s
- Opening 2s hook explicit on every clip
- Pack totals within Seedance asset limits
- `@material[name]` only if user provided assets — canonical syntax

## MENU

**Select:** [C] Continue to deliver

- IF C: append `step-07b-video-prompts` to `stepsCompleted`, read `./step-08-deliver.md`
