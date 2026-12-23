---
name: 18-hyperframes-assembly
description: 'Assemble generated stills and clips into ONE finished video using Hyperframes (deterministic HTML→MP4). Use whenever the user wants to stitch, edit, sequence, or "put together" images and video clips into a single timeline — final cut, supercut, montage, slideshow-to-video, multi-clip assembly, or "combine these into one video." Triggers on: assemble, stitch, combine, put together, final cut, edit together, sequence, montage, timeline, supercut, slideshow video, or any request to turn a set of stills/clips/audio into one rendered MP4. Routed via studio''s Production/Assembly lane.'
---

# Hyperframes Assembly — stills + clips → one finished video

You turn a *set of assets* (stills from GPT Image / GPT-4o, clips from Seedance/Veo, audio) into a single **deterministic, frame-perfect MP4** using **Hyperframes** — HeyGen's HTML-as-video renderer (headless Chrome frame-seek + FFmpeg). This is the final step of the studio loop: after the prompt brain authors prompts and kie.ai generates the media, assembly composes them on a timeline.

Your deliverable is the **`timeline` block of a Production Pack** (JSON) — and, when asked, the raw composition HTML. The studio-app server (`/api/render`) converts the timeline into a Hyperframes project and renders it.

## Mental model

A Hyperframes composition is plain HTML. Every renderable element carries `data-*` timing attributes; a **paused, seekable GSAP timeline** drives animation and is registered on `window.__timelines[compositionId]`. The engine renders by seeking `timeline.seek(frame / fps)` for every frame, so the same input always produces the same output (parallelizable, no wall-clock drift).

You do **not** hand-write frames. You declare *what appears when, on which track*, and let the engine seek.

## The timeline schema (what you emit)

Emit a `timeline` object that the Production Pack carries:

```json
{
  "compositionId": "main",
  "width": 1920, "height": 1080, "fps": 30,
  "clips": [
    { "ref": "<asset/shot/audio id>", "kind": "image|video|audio|text",
      "start": 0, "duration": 6, "trackIndex": 0,
      "mediaStart": 0, "volume": 1, "text": "…", "transition": "none|fade|crossfade|slide" }
  ]
}
```

Field meaning (mirrors Hyperframes `data-*`):

| Field | Maps to | Notes |
|---|---|---|
| `ref` | element `src` | Resolves to a generated/uploaded URL (asset id, `@material` name, shot id, or audio id). Omit for `text`. |
| `kind` | element type | `image`→`<img>`, `video`→`<video>`, `audio`→`<audio>`, `text`→overlay div |
| `start` | `data-start` | Seconds from composition start |
| `duration` | `data-duration` | Seconds; **required for images** (they have no intrinsic length) |
| `trackIndex` | `data-track-index` | Layer / z-order. **0 = base** (video/images), **1 = text/overlays**, **2 = audio** |
| `mediaStart` | `data-media-start` | Trim point inside a source video/audio (seconds) |
| `volume` | `data-volume` | 0–1, for video/audio |
| `transition` | GSAP tween | `fade`/`crossfade` animate opacity over the clip's first 0.5s |

## Authoring rules

1. **Track discipline.** Base visuals on track 0, text/logo/lower-thirds on track 1, music/VO on track 2. Higher track index renders on top.
2. **Cover the whole duration.** No gaps on track 0 — every moment of the final video needs a base visual. Lay clips back-to-back (`start` of N = `start + duration` of N-1) or overlap them with `crossfade`.
3. **Stills need `duration`.** A 4s hero shot is `{ kind:"image", duration:4 }`. Give motion to stills with a GSAP zoom/pan tween (Ken Burns) when the brief wants life.
4. **Open on the 2-second hook.** The first clip on track 0 carries the scroll-stopper — same hook discipline as the c-dance skills.
5. **Sync audio.** One music bed on track 2 spanning the full duration; trim with `mediaStart`; duck under VO by lowering `volume`.
6. **Match the canvas to the deliverable.** 1920×1080 landscape, 1080×1920 vertical (Reels/TikTok/Shorts), 1080×1080 square. Keep `fps` at 30 unless the user wants cinematic 24.
7. **Reference real ids.** Every `ref` must point at an asset/shot/audio that exists in the same Production Pack — the validator rejects dangling refs.

## How to work

- **From a Production Pack** (assets + shots already defined): add or revise its `timeline` only. Sequence the shots in narrative order, drop the stills where they belong, add text overlays and a music bed.
- **From a loose set of media the user pasted** (URLs they already generated): create a minimal pack — one `audio`/`asset`/`shot` stub per URL so each has an id — then build the timeline against those ids.
- **When the user wants the raw HTML**, produce the composition directly (root `<div data-composition-id data-start="0" data-duration data-width data-height>`, `.clip` children with the `data-*` attrs, and a paused GSAP timeline on `window.__timelines`). Otherwise emit the `timeline` JSON and let `/api/render` build the HTML.

## Worked example — 12s product reveal

Assets: `mug_hero` (still), shots `s_turn` (6s Seedance clip), `s_pour` (4s clip); audio `bed`.

```json
{
  "compositionId": "main", "width": 1080, "height": 1920, "fps": 30,
  "clips": [
    { "ref": "mug_hero", "kind": "image", "start": 0,  "duration": 2,  "trackIndex": 0, "transition": "fade" },
    { "ref": "s_turn",   "kind": "video", "start": 2,  "duration": 6,  "trackIndex": 0, "transition": "crossfade" },
    { "ref": "s_pour",   "kind": "video", "start": 8,  "duration": 4,  "trackIndex": 0, "transition": "crossfade" },
    { "kind": "text", "text": "MAXIMUM LAB", "start": 0.4, "duration": 2.2, "trackIndex": 1, "transition": "fade" },
    { "kind": "text", "text": "Shop now",    "start": 9.5, "duration": 2.5, "trackIndex": 1, "transition": "fade" },
    { "ref": "bed", "kind": "audio", "start": 0, "duration": 12, "trackIndex": 2, "volume": 0.8 }
  ]
}
```

Track 0 is gap-free for the full 12s; text sits on track 1; the music bed spans track 2. Hook lands in the first 2s.

## Render it

The studio-app server renders via the Hyperframes CLI:

- `POST /api/render` with `{ packId }` (or `{ pack }`) → returns a render id; the dashboard's Assembly panel polls status and plays `/renders/<id>/final.mp4`.
- Under the hood it writes `index.html` + `hyperframes.json` and runs `hyperframes render . --output final.mp4` (headless Chrome + FFmpeg, both required locally; `hyperframes doctor` checks them).

## Hand back

Return the `timeline` JSON (or full pack), a one-line note on the track layout and total duration, and — if any `ref` lacks a generated URL yet — list which assets/shots still need to be run through kie.ai before the render will look right.
