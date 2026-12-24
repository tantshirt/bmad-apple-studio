# Step 1: Workflow Initialization

**Progress: Step 1 of 8** — Next: Brand Intake

## STEP GOAL

Initialize the carousel artifact, detect continuation, set `carouselSlug`, and confirm **static** vs **video** format if unclear.

## MANDATORY RULES

- Read this file completely before acting.
- Facilitator mode: confirm with user before heavy generation.
- Do not load step-02 until user selects **C** (Continue) at the menu.
- Speak in the user's language.

## Sequence

### 1. Ensure output directory exists

Create `{project-root}/_bmad-output/carousel-artifacts/` if missing.

### 2. Check for existing workflow

- If user provided a slug, use it; else derive from brand/topic (kebab-case, e.g. `acme-skincare-carousel`).
- Look for `{carouselArtifacts}/{carouselSlug}.md`.
- If exists and `step-08-deliver` **not** in `stepsCompleted` → load `./step-01b-continue.md` and STOP.
- If exists and complete → ask if they want a new slug or to revise.

### 3. Fresh setup

**A. Discover context** (optional): scan `{project-root}` for `*brief*.md`, brand docs, `design/council/CHARTER.md`, `project-context.md`. List findings; ask if user wants any loaded into `inputDocuments`.

**B. Format detection**

| User signals | `format` in frontmatter |
|--------------|-------------------------|
| images, graphics, Canva, GPT Image, static, designs | `static` |
| clips, motion, Reels carousel, animate, video | `video` |
| unclear | Ask **once**: "Static image slides (GPT Image 2) or video clips (Seedance)?" |

**C. Create artifact**

- Copy `../templates/carousel-output-template.md` → `{carouselArtifacts}/{carouselSlug}.md`
- Set frontmatter: `carouselSlug`, `format`, `platform: instagram`, `stepsCompleted: []`, `inputDocuments: []`

### 4. Report to user

Summarize: slug, path, format, any loaded docs.

## MENU

**Select:** [C] Continue to brand intake

- IF C: append `step-01-init` to `stepsCompleted`, then read `./step-02-brand-intake.md`
