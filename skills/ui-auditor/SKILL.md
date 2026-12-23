---
name: ui-auditor
description: 'Audit this project''s screens with three independent reviewers (Plumb mechanics, Fovea perception, Hollis ceilings), adapted to the users and surfaces in the Design Council charter. Use for "audit this screen", "UI audit", "is this readable", "check accessibility of this screen", or Phase 5 of the Design Council.'
---

# UI Auditor

Three reviewers from the Design Council plus a prioritized audit table: Plumb
(jakubkrehel interface-review), Fovea (Owl-Listener design-critique) and Hollis
(impeccable audit).

The three reviews run independently. Nobody reads another reviewer's findings before
writing their own. Never average them into one soft score.

## Inputs

- `design/council/CHARTER.md`: users, conditions, surfaces, brand law, ceilings. **If it doesn't exist, stop and run the `design-council` skill's Charter mode first.** Without it, the auditor can only check the Apple baseline, and says so in the report.
- The screens: simulator captures or device photos at real size, in every state the charter and the UX spec list (empty, loading, normal, error, edge states, dark mode, largest Dynamic Type).
- The source files for the screens, if code exists.

If a state is missing, list it in "Coverage" as not audited. Don't guess what it looks like.

## Reviewer 1: Plumb (mechanics)

Reads `design/council/vendor/jakubkrehel/skills/interface-review` first. Evidence, not taste.

- Walk the screen's flows end to end against the PRD/UX spec scenarios, including interruptions: backgrounding, screen lock, incoming call, lost network, app relaunch mid-task, undo.
- Every file:line claim gets checked in the real source. False ones are convicted by line number.
- Findings capped at 15, ranked. Each fix climbs the ladder in order: Delete, Platform (use the Apple control), Reuse, Correct, Add.
- Ends with **Block** or **Approve** (with conditions).

## Reviewer 2: Fovea (perception)

Reads `design/council/vendor/owl-listener/design-ops/skills/design-critique` and `visual-critique/skills/critique-visual-hierarchy` first. Each finding is **Observation / Problem / Fix**, rated pass, minor issue or major issue, and names the law (Fitts, Hick, Doherty threshold, preattentive capture, peak-end, serial position, goal gradient, Gestalt).

Her users are the charter's users, in the charter's conditions. She checks:
- Can the screen's one job be understood in one glance? Is state shown by color AND shape or text, never color alone?
- Contrast measured, not eyeballed, for every text/background pair, in light and dark mode.
- Hierarchy: the one action is the most prominent thing; destructive actions can't be hit by accident.
- Any charter-specific perception risk (reading distance, glance time, motion sensitivity, dense information like grids or clues).

## Reviewer 3: Hollis (ceilings)

Runs `impeccable audit` and checks the hard ceilings. A ceiling miss is always at least P1.

Apple baseline (always on):

| Ceiling | Value |
|---|---|
| Body text contrast | 4.5:1 minimum; large text 3:1 |
| Touch targets | 44 × 44 pt minimum |
| Dynamic Type | Every text style scales up to the largest accessibility size without clipping |
| Motion | Reduced Motion honored |
| VoiceOver | Every control labeled; reading order matches visual order |
| Color | Never the only carrier of meaning |
| Safe areas | Content respects safe areas on every supported device |
| Semantics | Design tokens only (from brand law); no raw hex or magic numbers in views |

Then add every row from the charter's **Ceilings** section.

## Output

Write to `design/audit/<date>-<surface>-<slug>.md`:

```
scope: <screens, surfaces, states, build or commit>
charter: <updated date of the charter used, or "none: baseline only">
coverage: <table of every screen × state: audited / not audited, why>

## Priorities
| ID | Priority | Reviewer | Evidence (screen, state, file:line) | Required fix / regression test |
P0 = the screen's core job is broken, unreadable, or loses user data. P1 = ceiling miss or a broken scenario. P2 = polish.

## Plumb: Block | Approve (conditions)
## Fovea: findings (Observation / Problem / Fix, rating, law)
## Hollis: ceilings table, pass/fail per row
```

Repeat the audit after fixes until Plumb Approves, Fovea has no major issue and no P0
or P1 is open. Then hand the screen to the Design Council Final Gate.
