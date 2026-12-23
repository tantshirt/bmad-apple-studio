# Step 7a: Static Prompts (GPT Image 2)

**Progress: Step 7 of 8** — Next: Deliver

## STEP GOAL

Emit **one production-ready GPT Image 2 prompt per slide** with Brand Kit palette lock and verbatim on-slide text.

## Reference

- `image-gpt2` skeleton and Pattern 4 (series continuity)
- Project exemplar: `MaximumLab_Skims_ImagePrompts.md` (numbered prompts + shared PALETTE block)

## Sequence

### 1. Re-read Brand Kit and Slide Plan from artifact.

### 2. Default mode: one prompt per slide

For each slide `01..N`, append to `## Prompts`:

```markdown
### Slide {NN} — {Role}: {short title}

\`\`\`
TYPE: {poster / infographic slide / product shot / ...}
SUBJECT: {what appears — concrete}
STYLE: {visual style} + color palette: primary {#hex}, secondary {#hex}, accent {#hex}, text {#hex}. Match Brand Kit exactly.
COMPOSITION: {layout, hierarchy, negative space, safe margins}
TEXT: {every on-slide string in quotes, verbatim}
BACKGROUND: {from Brand Kit}
LIGHTING: {from Brand Kit}
REFERENCES: {if uploads: "Use uploaded image 1 for logo placement only" etc., else omit}
CONSTRAINTS: {Brand Kit negatives} + no watermarks, no extra text beyond quoted lines, no palette drift from Brand Kit, consistent typography across series (slide {i} of {N}).
ASPECT: {1024x1024 or 1024x1536 from step-04}
\`\`\`
```

### 3. Optional grid mode (only if user asked)

Single 2×N or N×1 grid prompt — only when user explicitly wants one-shot generation. Note in artifact that per-slide regeneration is harder.

### 4. Quality pass (self-check before menu)

- Every slide has CONSTRAINTS line
- STYLE echoes hex from Brand Kit
- Slide 1 reads as hook; slide N reads as CTA
- No vague counts — use "exactly" where elements are counted

## MENU

**Select:** [C] Continue to deliver

- IF C: append `step-07a-static-prompts` to `stepsCompleted`, read `./step-08-deliver.md`
