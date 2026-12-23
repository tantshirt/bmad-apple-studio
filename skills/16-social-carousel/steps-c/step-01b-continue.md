# Step 1b: Continue Workflow

## STEP GOAL

Resume an in-progress carousel artifact from the last completed step.

## Sequence

1. Read `{carouselArtifacts}/{carouselSlug}.md` fully (frontmatter + body).
2. Read `stepsCompleted` in frontmatter.
3. Map last step → next step:

| Last completed | Load next |
|----------------|-----------|
| (empty) | `step-01-init.md` |
| `step-01-init` | `step-02-brand-intake.md` |
| `step-02-brand-intake` | `step-03-brand-kit.md` |
| `step-03-brand-kit` | `step-04-platform.md` |
| `step-04-platform` | `step-05-narrative.md` |
| `step-05-narrative` | `step-06-copy.md` |
| `step-06-copy` | `step-07a-static-prompts.md` if `format: static`, else `step-07b-video-prompts.md` |
| `step-07a-static-prompts` or `step-07b-video-prompts` | `step-08-deliver.md` |
| `step-08-deliver` | Workflow complete — offer revisions or new carousel |

4. Tell user: "Resuming **{brandName or slug}** from after **{last step}**. Next: **{next step name}**."
5. Read and follow the next step file completely.
