# Step 4: Platform Specs (Instagram)

**Progress: Step 4 of 8** — Next: Narrative

## STEP GOAL

Lock Instagram format: aspect ratio and slide/clip count (5–8 default).

## Reference

Load mentally: `data/instagram-carousel-specs.md` (already in persistent_facts).

## Sequence

### 1. Confirm with user (one message)

| Choice | Set frontmatter |
|--------|-----------------|
| Square feed | `aspect: "1080x1080"` → GPT `1024x1024` |
| Portrait feed | `aspect: "1080x1350"` → GPT `1024x1536` |
| Video clips | `aspect: "1080x1920"` per clip (9:16) |

**Slide count:** default **6**; accept 5–8. Set `slideCount` in frontmatter.

For **video**: confirm clip count ≤ 6.

### 2. Append to artifact

Under Brand Kit, add:

```markdown
### Platform
- **Network:** Instagram
- **Format:** {static|video}
- **Aspect:** {frontmatter aspect}
- **Slides/clips:** {slideCount}
- **Safe zones:** ~10% margin; text legible at phone scale
```

## MENU

**Select:** [C] Continue to narrative arc

- IF C: append `step-04-platform` to `stepsCompleted`, read `./step-05-narrative.md`
