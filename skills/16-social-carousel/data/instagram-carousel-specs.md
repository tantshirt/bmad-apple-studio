# Instagram Carousel — Platform Specs (v1)

Reference for `16-social-carousel` workflow steps 04 and 08.

## Format

| Spec | Value |
|------|-------|
| Primary aspects | **1:1** (1080×1080) or **4:5** (1080×1350) |
| GPT Image 2 mapping | 1024×1024 (1:1) or 1024×1536 (4:5) |
| Video carousel clips | **9:16** (1080×1920) per clip when format is video |
| Optimal slide count | **5–8** slides (or clips) |
| Max clips (video carousel) | **6** clips per post (Reels carousel guidance) |

## Slide 1 — Hook (critical)

- Slide 1 does ~90% of stop-the-swipe work.
- One line maximum on slide 1: bold question, surprising stat, or direct promise.
- Specificity beats generic hooks ("3 mistakes killing your retention" > "Tips for growth").
- Strong visual contrast; readable at phone scale.

## Visual consistency

- Same font family across all slides (max **2–3** typefaces total).
- Brand palette locked before prompts — every slide echoes primary/secondary/accent hex.
- Typography hierarchy: headline > subhead > body > fine print.
- Safe zones: keep text inside ~10% margin from edges (UI overlays, crop).

## Narrative & engagement

- **One idea per slide.** If a point needs two slides, split it.
- Completion rate (users reaching the last slide) is a ranking signal — earn the swipe.
- Final slide CTA must feel like the natural next step, not an afterthought.
- Optional: soft CTA on slide 2–3 for high-intent topics (save, DM keyword) — final slide still owns primary CTA.

## Static vs video

| Static (GPT Image 2) | Video (Seedance) |
|----------------------|------------------|
| One prompt per slide | One prompt per clip |
| Palette + type lock in every `STYLE` line | Brand kit in opening beat of each clip |
| Verbatim on-slide text in quotes | On-screen text timed in first 2s when used |

## Post metadata (step 08)

- Caption: hook line + value summary + CTA + 3–8 hashtags (mix reach + niche).
- First comment can hold extended CTA or link placeholder.
