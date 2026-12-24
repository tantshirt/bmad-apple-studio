# Media in PRs

## Rules

- Only for UI or visible behavior. Backend PRs use evidence tables instead.
- **Say how it was made** in the heading or the line above: `## Screenshots (Playwright, mocked /status/v1, other requests blocked)`, "These are simulated runs with the backend stubbed with realistic delays", "(dashboard harness, illustrative fixtures)".
- Apple apps: simulator captures, one iPhone and one iPad size when the layout differs. Web: desktop **1440** and phone **390** (add 320 when testing tight layouts).
- GIFs for flows (things that move or take steps). PNGs for states.
- Files numbered in reading order, descriptive: `1-undo-iphone.gif`, `2-undo-ipad.gif`, `before/tap-390-bar29.png`, `after/tap-390-bar29.png`.
- Keep GIFs under ~2 MB (ideal 100 KB–1 MB). `to-gif.sh` does 12 fps, 760 px wide.
- Alt text: short label of what is shown.

## Hosting

Media lives on an orphan branch `pr-assets-<slug>` in the same repo (or your fork), never on the feature branch. `scripts/push-assets.sh <slug> <dir>` creates it, pushes, cleans up the worktree, and prints URLs.

- Public repo: `https://raw.githubusercontent.com/<owner>/<repo>/pr-assets-<slug>/<file>`
- Private repo: `https://github.com/<owner>/<repo>/blob/pr-assets-<slug>/<file>?raw=true` (renders for logged-in reviewers with access).

Delete the asset branch only after the PR is merged *and* you no longer need the images (the PR body breaks when it's gone). Default: keep it.

## Embeds

**Two flows side by side (mature form):**
```markdown
| Before: wrong tap stays on the board | After: Undo takes it back |
| --- | --- |
| <img src="<url>/1-before.gif" width="380"> | <img src="<url>/2-after.gif" width="380"> |
```
The column header *is* the caption.

**One follow-up image:**
```markdown
The same screen on iPad:

<img src="<url>/3-ipad.png" width="420">
```

**Before → after, one scenario per block:**
```markdown
**F2: 390px, tap the last bar**
| Before (nothing shows) | After |
|---|---|
| ![](<url>/before/tap-390-bar29.png) | ![](<url>/after/tap-390-bar29.png) |
```

**Caption inside the cell:**
```markdown
| Mismatch still said "proves they match"<br>![](<url>/before/x.png) | Mismatch note only<br>![](<url>/after/x.png) |
```

**Desktop + phone in one row:**
```markdown
| Desktop 1440 | Phone 390 |
|---|---|
| <img src="<url>/landing-1440.png" width="560"> | <img src="<url>/landing-390.png" width="240"> |
```

**Side by side without a table:**
```markdown
<img src="<url>/a.png" width="48%"> <img src="<url>/b.png" width="48%">
```

**Overflow shots:**
```markdown
<details><summary>Other tabs</summary>

![Settings](<url>/4-settings.png)
![Activity](<url>/5-activity.png)

</details>
```

## Capturing before/after

1. On the base branch (or `git worktree add ../base origin/main`, removed afterwards), start the app and run `capture.mjs shot … --out pr-media/before`.
2. On your branch, the same command with `--out pr-media/after`.
3. Same `--name` both times, so the pairs line up.

## Flow file for `capture.mjs record`

```json
[
  { "goto": "/checkout" },
  { "wait": 800 },
  { "fill": ["#amount", "10"] },
  { "click": "text=Pay it" },
  { "waitFor": "text=Payment complete" },
  { "wait": 1200 }
]
```
Paths in `goto` are relative to `--url`. Supported steps: `goto`, `click`, `fill`, `press` (`["selector","Enter"]`), `hover`, `waitFor`, `wait`, `scroll` (pixels).

Phone shots of a page with no `<meta name="viewport" content="width=device-width,initial-scale=1">` render at desktop width and come out tiny. Real apps usually have it; hand-made mock pages often do not.
