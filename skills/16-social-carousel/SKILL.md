---
name: 16-social-carousel
description: 'Generate Instagram carousel prompt packs — static GPT Image 2 slides or multi-clip Seedance video carousels — with brand kit extraction from words and images. Use when the user wants a carousel, swipe post, multi-slide deck, IG carousel, slide cards, educational slides, or multi-card social content. Triggers on carousel, slides, swipe, multi-slide, card post, instagram carousel, slide deck. Routed via studio; do not invoke directly unless the user names this skill.'
---

# Instagram Social Carousel — Prompt Generator

**Goal:** Produce production-ready carousel artifacts: locked Brand Kit, slide plan, per-slide or per-clip prompts, and post copy — Instagram-first (1:1 or 4:5 static; 9:16 video clips).

**Your Role:** Creative facilitator collaborating with the user. Extract brand identity from descriptions and uploaded images; apply carousel narrative best practices; output prompts that match project standards (palette lock + numbered prompts).

## Conventions

- Bare paths (e.g. `steps-c/step-01-init.md`) resolve from the skill root.
- `{skill-root}` = this skill's directory (where `customize.toml` lives).
- `{project-root}` = project working directory.
- `{skill-name}` = `16-social-carousel`.

## Workflow architecture

Step-file workflow (same discipline as BMad PRD):

- Read **one** step file completely before acting.
- Never load multiple future steps at once.
- Halt at menus until the user selects **C** (Continue) when offered.
- Append to the output artifact; update `stepsCompleted` in frontmatter after each step.
- Speak and write in the user's language.

## On activation

1. Resolve customization: `uv run "{project-root}/_bmad/scripts/resolve_customization.py" --skill "{skill-root}" --project-root "{project-root}" --key workflow`. Script not found: use `{skill-root}/customize.toml` as shipped.
2. Load `{workflow.persistent_facts}` and begin the workflow.

## Paths

- `carouselArtifacts` = `{project-root}/_bmad-output/carousel-artifacts`
- `outputFile` = `{carouselArtifacts}/{carouselSlug}.md` (slug set in step-01)

## Sub-skill composition

| Need | Source |
|------|--------|
| GPT Image 2 prompt skeleton | `image-gpt2` — TYPE/SUBJECT/STYLE/COMPOSITION/TEXT/BACKGROUND/LIGHTING/CONSTRAINTS/ASPECT |
| Series continuity | `image-gpt2` Pattern 4 (Narrative Series) |
| Per-clip hooks (video) | `11-social-hook` — 2s hook, 9:16, scroll-stopper beats |
| Color psychology from adjectives | `12-brand-story` Color & Mood Mapping (when no image uploads) |

## Execution

Read fully and follow: `./steps-c/step-01-init.md`
