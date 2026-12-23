# Carousel Deliverable Checklist

Used in step-08 and mirrored by `studio` Check Module for carousel packs.

## Brand Kit

- [ ] Primary, secondary, accent hex documented with usage rules
- [ ] Typography feel specified (weight, tracking, case)
- [ ] Photography/illustration style locked
- [ ] Negative constraints listed (colors, motifs to avoid)
- [ ] Voice/tone one-liner present

## Slide Plan

- [ ] Slide count between 5 and 8 (or user-approved exception noted)
- [ ] Each slide has exactly one narrative role
- [ ] Slide 1 is a hook (question, stat, or promise)
- [ ] Final slide has explicit CTA
- [ ] Copy readable at phone scale (headline length limits)

## Static prompts (GPT Image 2)

- [ ] One full prompt block per slide (unless user chose single grid)
- [ ] Every prompt includes `STYLE` with brand palette hex/ranges
- [ ] On-slide text is verbatim in quotes
- [ ] `CONSTRAINTS` line on every prompt
- [ ] `ASPECT` matches step-04 choice (1024×1024 or 1024×1536)
- [ ] Pattern 5 negations present (no watermarks, no extra text, etc.)
- [ ] Continuity: same palette/type across slides called out

## Video prompts (Seedance)

- [ ] One prompt per clip; clip count ≤ 6
- [ ] Each clip ≤ 15s; opening 2s hook explicit
- [ ] Total assets ≤ 9 img, ≤ 3 vid, ≤ 3 audio, ≤ 12 total across pack
- [ ] `@material[name]` syntax if references used
- [ ] Brand kit reflected in visual direction per clip

## Post copy

- [ ] Caption with hook + summary + CTA
- [ ] Hashtag set (3–8) relevant to niche
- [ ] Posting notes (aspect, slide order reminder)

## Artifact

- [ ] Frontmatter `stepsCompleted` includes `step-08-deliver`
- [ ] `format`, `platform`, `slideCount` populated
- [ ] File saved under `{carousel_artifacts}/{slug}.md`
