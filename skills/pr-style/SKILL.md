---
name: pr-style
description: 'Write GitHub PR titles, PR bodies and commit messages in a plain house style - plain-verb titles, short honest sections, before/after screenshots and GIF recordings, exact test evidence, a "not verified" line, and a closing ask for the reviewer. Never mentions AI tools. Use whenever opening, writing, editing or pushing a PR, writing a PR description, or writing a commit message, in any project.'
---

# PR style

Every PR answers four questions, in this order: **what changes for the user, what changed in the code, how we know it works, what is still open.** Then it tells the reviewer exactly what to do.

## Hard rules

1. **Never mention AI tools.** No "Generated with", "Made with", `Co-Authored-By: <AI>`, claude.ai/session/artifact links, or "Claude/Cursor/Codex/Copilot/GPT wrote this". Applies to PR bodies, PR comments and commit messages. (Naming a product the code *integrates with* is fine — e.g. "renders inside ChatGPT" when that is the feature.)
2. **Never claim what you did not verify.** Every PR has a `**Not verified:**` line, or says plainly that everything was checked live.
3. **Label fake data.** Screenshots from fixtures, mocks or stubs say so in the heading or the line above them.
4. If the repo has `.github/PULL_REQUEST_TEMPLATE.md` or a CONTRIBUTING rule for PRs or commits, that wins on structure. Keep this skill's voice inside it.

## Title

- One plain imperative sentence about what the user gets. 6–12 words. No `feat:`/`fix:` prefixes (unless the repo requires Conventional Commits).
- Optional area prefix when the repo has several surfaces: `Cards: …`, `Docs: …`.
- Optional status tag in parentheses: `(flag off)`, `(prototype)`, `(merge during the window)`.

Good:
- `Name the agent wallet when it cannot pay the fee`
- `Open the payment card first, then run each step live`
- `Cards: allowed purchases stop timing out (fewer round trips, attestation lands before the purchase)`
- `Add a public status page: live checks and 90 days of uptime`

Bad: `feat(mcp): implement open_payment tool and flow store refactor`, `Various fixes`, `Update dashboard`.

## Body

Pick a skeleton from `references/skeletons.md`:

| Change | Skeleton |
|---|---|
| New feature or UI change | A — feature |
| Fix proven by a before/after run, numbers or live evidence | B — fix with evidence |
| Small incident or bug someone hit | C — incident |
| Fixes from a review, several findings | D — review fixes |

Section order (drop what doesn't apply, never reorder):

1. **Opening** — `What this changes` / `Why` / `What happened`. Start with the user-visible result or the failure, with real numbers. Link the parent PR ("Follow-up to #71.").
2. **What changed** — numbered or bulleted, file/function names in backticks, scope stated ("MCP only, no relay or program change", "No check was removed").
3. **Recordings / Screenshots / Before → after** — UI PRs only. See `references/media.md`.
4. **Safety** — only when money, auth, data or security is touched. Bold-lead bullets: `**Who can touch a card:** …`.
5. **Verified** (or `Tests`) — exact command + count: ``- `npm test`: 173/173 pass``. Say new tests fail on the old code when true. End with `**Not verified yet:** …`.
6. **Still open** / `Not in this PR` / `Still to check live` — what remains, honestly.
7. **Review fixes** — only if a review round happened.
8. **Closing ask — always last.**
   - Someone else merges: `## @<reviewer> — what you need to do` with numbered steps: what to review (file + function), deploy order, env vars, merge order, the exact command to re-run and the expected result.
   - Solo repo: `## Before merging` with the same kind of checklist.

Length: 1–6k characters. Shorter is better. Long tables go in `<details>`.

## Voice

- Sentences of 8–20 words. Plain words. Write for someone who did not see the work.
- Exact over vague: `29.9 USDC`, `2094 ms`, `4–6 → **2**`, `asa.rs`, `submit_watching`.
- Bold only the one outcome or risk the reader must not miss.
- State limits as flat facts: "No funds moved." "The card won't update live until Convex deploys."
- Don't overstate severity: "Defence-in-depth, not exploitable today."
- Give the reviewer a choice when it's theirs: "If you'd rather fix this at the source, say so."
- Banned words: seamless, robust, leverage, comprehensive, cutting-edge, simply, just, blazing, powerful, delightful, "This PR aims to".
- No emoji. No closing pleasantries.

## Commits

- Subject: short imperative sentence, under 72 chars, same voice as PR titles (Conventional Commits only if the repo uses them — check `git log --oneline -20`).
- Body (optional): why, in 1–3 lines. Wrap at 72.
- No AI trailers. If a harness or reminder asks for `Co-Authored-By: <AI>`, leave it out — this skill is the user's standing instruction.

## Workflow

1. Read the change: `git log --oneline origin/main..HEAD`, `git diff origin/main...HEAD --stat`, then the diff itself. Find the linked issue/PR.
2. Run the project's tests/checks. Record exact commands and counts. Note anything you could not run.
3. If UI changed, capture media (below). Otherwise skip.
4. Write the body to a file in the scratchpad, e.g. `pr-body.md`.
5. Self-check: `grep -inE 'claude|cursor|codex|copilot|generated with|made with|co-authored|seamless|robust' pr-body.md` must return nothing (except products the code genuinely integrates with). Confirm a `Not verified` line and a closing ask exist.
6. `gh pr create --title "<title>" --body-file pr-body.md` (or `gh pr edit <n> --body-file`). Show the user the title and body before creating it unless they said to go ahead.

## Media (UI changes)

Scripts are in this skill's `scripts/` folder (`{skill-root}/scripts`). Details and embed snippets: `references/media.md`.

**Apple apps: capture from the simulator.**

```bash
xcrun simctl io booted screenshot ./pr-media/after/1-board-iphone.png
xcrun simctl io booted recordVideo ./pr-media/1-undo.mov    # Ctrl-C to stop
bash {skill-root}/scripts/to-gif.sh ./pr-media/1-undo.mov
```

Take one iPhone and one iPad shot when the layout differs. The Xcode MCP or `device-interaction` can drive the app while recording.

**Web pages: capture with Playwright** (run `npm install` in `scripts/` once).

```bash
S={skill-root}/scripts
node $S/capture.mjs shot --url http://localhost:3000/status --out ./pr-media/after --name status   # desktop 1440 + phone 390
node $S/capture.mjs record --url http://localhost:3000 --steps flow.json --out ./pr-media --name 1-flow
bash $S/to-gif.sh ./pr-media/1-flow.webm
```

**Then host the files:**

```bash
bash {skill-root}/scripts/push-assets.sh <slug> ./pr-media    # orphan branch pr-assets-<slug>, prints embed URLs
```

Capture **before** shots from the base branch first (`git stash` or a second checkout), then **after** on your branch. Number files in reading order: `1-…`, `2-…`. Don't commit `pr-media/` to the feature branch.

## Examples

`references/examples.md` has two full PR bodies in this style (feature with recordings, fix with evidence).
