---
name: image-gpt2
description: 'Generate production-grade image prompts for GPT Image 2 (OpenAI gpt-image). Use whenever the user wants a still image, poster, logo, thumbnail, infographic, product shot, character art, avatar, app/web UI mockup, comic page, or any text-to-image or image-edit prompt. Triggers on: image, picture, poster, flyer, logo, thumbnail, infographic, avatar, profile pic, product photo, character design, illustration, mockup, comic panel, or any "make me an image / generate a picture" request. Use even when the user just says "design something" or describes a visual without the word image.'
---

# GPT Image 2 — Production Image Prompt Generator

Turns a rough visual idea into a precise, structured GPT Image 2 prompt that renders correctly the first time. Distilled from the awesome-gpt-image-2 methodology (2,000+ vetted prompts).

---

## What GPT Image 2 Is Good At (lean into these)

- **Pixel-perfect text rendering** — headlines, labels, multilingual typography in one shot
- **Cross-image / identity consistency** — same face or product across a series via reference images
- **Commercial-grade layout** — posters, infographics, exploded diagrams, UI mockups
- **Numeric precision** — honors exact counts ("exactly 3 icons", "2×2 grid")
- **Image editing** — accepts uploaded references for identity, style, or composition anchoring

Weak spots to defend against in every prompt: deformed hands/fingers, drifting faces across a series, unwanted collages, watermarks, "AI" plastic skin. Always add the relevant **negative constraints** (see Pattern 5).

---

## The Prompt Structure

GPT Image 2 responds best to an **explicit, front-loaded, structured** prompt. Use this skeleton (prose or JSON-ish — both work; JSON-ish wins for layout-heavy requests):

```
TYPE:        [poster / portrait / infographic / product shot / logo / UI / comic page / ...]
SUBJECT:     [the main object or person — be concrete]
STYLE:       [photography type | render technique | art movement] + color palette
COMPOSITION: [framing, camera angle, where things sit, element counts]
TEXT:        [exact words to render, verbatim, in quotes] + font feel + placement
BACKGROUND:  [environment / backdrop / negative space]
LIGHTING:    [key light, mood, time of day]
REFERENCES:  [what each uploaded image is for: identity / style / product / layout]
CONSTRAINTS: [explicit exclusions — no extra fingers, no watermark, no collage, ...]
ASPECT:      [1024x1024 / 1536x1024 / 1024x1536 — pick from intended use]
```

Rules that move quality the most:
1. **Objective first.** Open with the one-line "what this image is for" so the model anchors correctly.
2. **Quote text verbatim.** Any words that must appear go in quotes, exactly: `the headline reads "LAUNCH DAY"`.
3. **Numbers, not adjectives.** "exactly 6 product cards in a 3×2 grid" beats "several products".
4. **Name the references.** "Use uploaded image 1 as the only identity reference; uploaded image 2 for background style."
5. **Always negate artifacts.** Close every prompt with the constraint line.

---

## The 5 Reusable Patterns

Pick the pattern that matches intent, then fill the skeleton.

### 1. Character / Identity Consistency
For avatars, series, or "same person, new scene".
> Use uploaded image 1 as the **only** identity reference. Preserve exactly: face shape, facial proportions, eyes, nose, lips, skin tone, hairstyle, hair volume, hairline, overall vibe. Do not beautify, age, or restyle the face. New: [pose / outfit / setting]. Constraints: no AI-smoothed skin, no face drift, no extra people.

### 2. Multi-Panel / Grid
For storyboards, expression sheets, before/after, lookbooks.
> [N×M] grid, [white/no] dividers, identical framing and lighting in every cell, same subject across all cells, only [pose/expression/angle] changes per cell. Cell order: 1=[…], 2=[…]. Constraints: no merged panels, no collage bleed, consistent subject scale.

### 3. Scene-Setting by the Numbers
For infographics, maps, product layouts — anything that must be reproducible.
> Centerpiece: [subject]. Place **exactly** [n] [elements] arranged [how]. [k] callout labels with leader lines. Numeric layout: [margins, spacing]. Constraints: no extra elements beyond the counts given, no decorative clutter.

### 4. Narrative Series
For comic pages, day-in-the-life, step sequences.
> Page/Frame [i] of [N]: [scene + time-of-day progression]. Keep [character] identity and art style identical to frame 1. Continuity: [recurring props]. Constraints: consistent character, consistent palette across frames.

### 5. Constraint-Negation (append to ANY prompt)
> Constraints: no watermarks, no signature, no extra fingers or malformed hands, no distorted faces, no unintended text, no collage unless specified, no logos unless specified, photorealistic skin texture (no plastic/AI sheen).

---

## Category Quick-Map

| User wants… | TYPE + dominant pattern |
|---|---|
| Profile pic / avatar | portrait + Pattern 1 |
| YouTube thumbnail | poster + bold verbatim TEXT + Pattern 5 |
| Infographic / diagram | infographic + Pattern 3 |
| Comic / storyboard | comic page + Pattern 2 or 4 |
| Product marketing / e-comm | product shot + Pattern 3 + Pattern 5 |
| Logo / wordmark | logo + verbatim TEXT, vector-clean, flat |
| Poster / flyer | poster + Pattern 3, typography-led |
| App / web UI mockup | UI + Pattern 3, exact components & labels |
| Game asset | asset on transparent/neutral bg + Pattern 5 |
| Expression / pose sheet | grid + Pattern 2 |

Styles bank (mix freely into STYLE): photography (editorial / product / portrait), cinematic, anime/manga, illustration, 3D render, pixel art, oil, watercolor, cyberpunk, minimalism, isometric, flat vector, risograph, claymation.

---

## Output Instructions

When invoked, produce **exactly this**, nothing else:

1. **The prompt** — filled skeleton, ready to paste into GPT Image 2. Verbatim text in quotes. Constraint line always present.
2. **Aspect + size** recommendation tied to the use case.
3. **Reference checklist** — what to upload and what each image is for (only if references help).
4. One **variation lever** — the single thing to change for an alternate take.

Keep it tight. No preamble, no explanation of the methodology — just the production-ready prompt.
