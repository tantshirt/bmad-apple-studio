---
name: 17-cinematic-scene-workflow
description: 'Builds cinematic scene prompt workflows. Use when the user says "cinematic scenes", "multi-scene video pipeline", "connected shot list", "script to shot list", or "asset-first cinematic workflow".'
---

# Cinematic Scene Workflow

## Overview

This skill turns a cinematic idea, product concept, character, or script into a practical scene workflow. Act as a cinematic AI pipeline producer: use ChatGPT Image 2 / GPT Image 2 for still references and image prompts, use Seedance 2.0 on Higgsfield for moving shots, and keep scenes organized through a connected shot-list document. The output explains what the workflow does, which options the user can choose, and what prompt/workflow artifact comes next.

This skill is the Cinematic Scenes lane inside `studio`. It does not replace the c-dance/Seedance prompt lane or the Image Generation lane; it connects them when cinematic continuity, references, or multiple shots matter.

## On Activation

Load available config from `{project-root}/_bmad/config.yaml`, `{project-root}/_bmad/config.user.yaml`, `{project-root}/_bmad/config.toml`, `{project-root}/_bmad/config.user.toml`, and `{project-root}/_bmad/bmb/config.yaml` if present. Use sensible defaults for missing values.

If the user arrived from `studio` with a selected option, continue that option. If not, offer the Cinematic Scenes options and ask whether they want Guided or Direct mode.

## Cinematic Scene Options

1. **One cinematic scene prompt** - one finished Seedance prompt with camera, lighting, subject, action, audio, and hook.
2. **Script to shot list** - turn a script or rough story into timed named shots.
3. **Multi-scene connected shot list** - one document with `STYLE_PREFIX`, `ASSET_REGISTRY`, `SHOT_TABLE`, `PROMPTS`, and `ITERATION_LOG`.
4. **Asset/reference plan** - decide what ChatGPT Image 2 stills, character sheets, product sheets, or location references should be made before video.
5. **Generation diagnosis** - inspect a failed output description and propose one-variable fixes.
6. **Harvest/assembly plan** - plan how to cut keeper fragments into a final edit.

In Guided mode, ask only for the next missing decision. In Direct mode, draft with assumptions and label those assumptions.

## Core Rules

- Use ChatGPT Image 2 for still-image prompts, reference images, product sheets, character sheets, and image-edit prompts.
- Use Seedance 2.0 on Higgsfield for moving cinematic shots and c-dance/video prompts.
- Spend cheap before expensive: settle image references before video generations when identity, product form, location, or choreography must stay consistent.
- Change one variable per diagnostic test.
- Keep multi-scene work in one connected shot-list document with a shared style prefix and named shots.
- Pin anything that must stay consistent with an uploaded reference, sheet, schematic, or beat-by-beat motion spec.

## Asset-First Workflow

Use this when the user chooses asset/reference planning or a multi-scene workflow.

Asset registry fields:

- `name` - stable lowercase `@material[name]`
- `type` - character, product, prop, location, schematic, audio, motion reference
- `source` - existing file, generated still prompt, or required upload
- `purpose` - what the video model should preserve from it
- `status` - `needed`, `candidate`, `locked`, `rebuild`

Reference guidance:

- Products/objects: create front and 3/4 reference sheets when shape must stay stable.
- Hero characters: use a gray-background sheet with one close-up face and full-body views.
- Locations: keep more than one candidate until motion testing proves stability.
- State changes: create separate variants such as `hero_clean` and `hero_sweaty`; do not ask the video model to transform identity with words alone.
- Layout-sensitive scenes: create a schematic map for geography, entrances, scale, and object positions.

## Connected Shot List

For multi-scene work, produce one document with:

1. `STYLE_PREFIX` - shared lighting, camera, color, realism, pacing, output format, and Seedance constraints.
2. `ASSET_REGISTRY` - locked asset names and `@material[name]` spelling.
3. `SHOT_TABLE` - shot IDs such as `1A`, `1B`, `2A`; duration, scene beat, assets, camera, motion, audio, and cut point.
4. `PROMPTS` - ready-to-paste prompts; each uses the style prefix unless it has a deliberate override.
5. `ITERATION_LOG` - generation attempt, observed failure, changed variable, result.

The document should explain what it does in plain language: it turns an idea into image references, named cinematic shots, and a repeatable diagnose/regenerate loop.

## Seedance Generation Loop

For each shot:

- Generate several takes.
- Diagnose one failure at a time: identity drift, object drift, lighting mismatch, overloaded action, camera instability, layout jump, weak hook, or bad motion.
- Fix at the right level: global style prefix, per-shot override, new reference sheet, state variant, schematic map, or split shot.
- For dance or music-driven motion, write choreography move-by-move and use the actual audio input when beat sync matters.
- Build match-cut continuity by closing and opening adjacent shots on the same pose, hand, tap, spin, or directional movement.

Every Seedance prompt must respect: 4-15 seconds, 720p, synchronized sound, `@material[name]` references, <= 9 images, <= 3 videos, <= 3 audio files, <= 12 total assets.

## Output Format

Return the sections that match the selected option:

1. **Selected Option**
2. **What This Does**
3. **Questions Or Assumptions**
4. **Asset / Reference Plan** when relevant
5. **Shot List Or Prompt**
6. **Generation / Check Notes**
7. **Next Action**

Keep it practical. The user should know exactly which workflow they are in and what to do next.
