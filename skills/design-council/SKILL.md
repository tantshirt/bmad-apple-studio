---
name: design-council
description: 'Run the Design Council (nine design-skill owners judged by Sally, the UX designer) on any screen, flow, App Store screenshot, icon, image or preview video for this project. Starts by writing a project charter from the brief/PRD, then adapts to it. Also the Final Gate before anything ships. Use for "design council", "council review", "final gate", "is this ready to ship".'
---

# Design Council

Nine members, each owning one upstream design-skill repo and arguing from its actual
method. Sally, the BMAD UX Designer (`bmad-agent-ux-designer`), presides as judge.
The council advises. Sally rules.

The council knows nothing about the product until the charter exists. It never
invents product facts: it reads them from the charter, and the charter reads them
from the plan.

## Conventions

- `{project-root}` is the nearest folder containing `_bmad/`. `{skill-root}` is this skill's folder.
- **Charter:** `{project-root}/design/council/CHARTER.md`. Holds every project-specific fact (product, users, surfaces, brand law, claims law, conflicts, ceilings).
- **Roster:** the Apple Studio module's `roster.toml` (beside `bmod-apple/bmod.toml`), party group `design-council`. Project tuning goes in `_bmad/custom/bmad-party-mode.toml`, which overrides members by `code`.
- **Upstream repos:** `{project-root}/design/council/vendor/<folder>/`, one per member. If the folder is missing, run `bash {skill-root}/scripts/fetch-vendor.sh` from the project root (it clones them and adds the folder to `.gitignore`):

  | Member | Folder | Repo | Owns |
  |---|---|---|---|
  | Nils | `emilkowalski` | emilkowalski/skills | motion, apple-design |
  | Wren | `conardli-garden` | ConardLi/garden-skills | grounding, image prompting |
  | Sol | `elaya` | elayadesign/ai-design-skills | strategy, copy |
  | Ravi | `mengto` | MengTo/Skills | recipes, media |
  | Plumb | `jakubkrehel` | jakubkrehel/skills | interface-review |
  | Indigo | `tastemaker` | codeswithroh/tastemaker | style extraction |
  | Fovea | `owl-listener` | Owl-Listener/designer-skills | design-critique, visual hierarchy |
  | Hollis | (none) | the `impeccable` skill, installed by the module's setup script | implementation, ceilings |
  | Kestrel | (none) | the charter | brand law, claims law |
- Work products land in `design/council/<topic>/`. Gate verdicts in `design/council/gate/`.

## On activation

1. **No charter?** Run Charter mode first. Nothing else runs without it.
2. **Charter older than the plan?** If the brief, PRD, UX spec or architecture changed after the charter's `updated:` date, offer to re-run Charter mode before reviewing. The council adapts as the plan moves.
3. Read the charter, then look at the real thing before asserting anything: the screen in the simulator, the image file, the canvas, the reference.
4. Name the **surface** (from the charter's surface list) and the **one job** and **one action** of the thing under review. If the user hasn't said, ask. This is the one question worth blocking on.
5. Pick the mode: Council pipeline (designing or changing something) or Final Gate (a finished artifact about to go public).

## Charter mode

Builds the council's knowledge of the project. Run it once the plan exists, and again whenever the plan shifts.

1. **Read what exists**, newest first: product brief, PRD, UX spec, architecture, epics (`_bmad-output/`, `docs/`), any brand or design-system file, existing screens or images. List what was read.
2. **Ask only for gaps** the documents don't answer, in one batch, max 5 questions. Never guess a fact into the charter. Unknowns go in as `TBD` with who decides.
3. **Write `design/council/CHARTER.md`** with this shape:

```
updated: <date>
sources: <files read>

## Product
One sentence: what it is, who it's for, why they open it.

## Users and conditions
Who, where, how they look at the screen (distance, time per glance, hands, light, mood).

## Surfaces
Each surface (iPhone, iPad, Watch, Mac, App Store listing, social, print...) with its reading distance.

## Brand law
Path to the design system, or "none yet: Phase 0 proposes one". Locked tokens, type, voice.

## Claims law
Universal rules (always on):
1. No fake reviews, ratings, "#1" claims or "as seen on" logos. A placeholder beats a fake.
2. No real people, brands or organizations (names, faces, logos) without written permission.
3. No health, medical, financial or results claims unless the owner approves the exact words.
4. App Store screenshots show the app in use (Guideline 2.3); device frames only from Apple's design resources.
Project rules: <added from the plan, e.g. content warnings, age rating, genre-specific limits>

## Conflicts to resolve
The clashes this project will hit, each with the members on each side (see "Standing tensions" below for the defaults).

## Ceilings
Apple baseline (see ui-auditor) plus project-specific rows.

## Open questions
TBD items, each with who decides.
```

4. **Tune the roster:** in `_bmad/custom/bmad-party-mode.toml`, add a `[[workflow.party_members]]` entry per member (same `code`) whose `persona` is the shipped one plus one sentence of project context (their user, their surface, their likely fight). Keep their method and repo unchanged.
5. Show the user the charter summary and the open questions. Sally signs it off.

## Convening

- **Deliberation:** `/bmad-party-mode --party design-council --mode agent-team`. Use when direction is contested. `--mode subagent` is the cheaper fallback.
- **Execution:** invoke members' skills directly, in pipeline order, when direction is settled.

Deliberation for Phases 0–2, execution for 3–6, unless the user asks otherwise.

## The pipeline

Sally gates every phase: she rules it serves a real user from the charter doing a real
job, names the member whose argument won, and says why the others lost. She may rule
against the whole council. **Hollis writes no code until Sally rules.**

### Phase 0: Ground the direction (Wren, Indigo)
Wren grounds the direction in real references from the charter's world (no designing from thin air). Indigo runs tastemaker extraction on the actual pixels. If there is no brand law yet, they propose one and Kestrel drafts `docs/brand/DESIGN-SYSTEM.md` for Sally and the owner to approve.
Gate: grounded in something real, recognizably this product.

### Phase 1: Strategy before pixels (Sol, Kestrel)
Sol writes the screen's job and copy, and for store assets the listing story (which screenshots, in which order, which one-line caption). Kestrel checks it against brand law and claims law.
Gate: exactly one job per screen and per screenshot.

### Phase 2: Resolve the conflicts (full council)
Work the charter's conflict table. Sally writes a ruling sheet to `design/council/<topic>/rulings-{date}.md`. It binds the rest of the run.

### Phase 3: Build (Nils, Ravi, Hollis)
Hollis writes SwiftUI, iterated on simulators, smallest surface first. Nils decides every animation. Ravi names the recipe used.
Gate: the build is the screen the ruling sheet described.

### Phase 4: Motion and haptics pass (Nils, Ravi)
Frequency gate over every animation and haptic: only the charter's key moments earn motion. Reduced Motion means gentler, not zero.

### Phase 5: Score and iterate (UI Auditor)
Run the `ui-auditor` skill. Three independent reviews (Plumb, Fovea, Hollis), never merged into a soft average. Repeat until Plumb Approves and Fovea reports no major issue.

### Phase 6: Store and media assets (Wren, Ravi, Indigo, Sol)
Only after the style lock. Screenshots, app icon, generated images, App Preview video. Wren writes image prompts (pair with the `image-gpt2` skill). Indigo verifies every color against the tokens. Sol writes captions.

## Standing tensions (defaults; the charter makes them concrete)

| Tension | The sides |
|---|---|
| Motion | Nils: shipping no animation is a win. Indigo: zero motion on a state change is a skipped step. |
| Typefaces | Sol bans overused faces (Inter). Brand law may lock them. |
| Brand color on text | Kestrel enforces brand law's pairings. Ravi pitches the bolder pairing for media. |
| Store screenshots | Sol: ad-style screenshots with captions. Fovea: the UI must still read at thumbnail size in search. |
| Targets | Plumb: one target size everywhere. Fovea: the charter's conditions may need bigger targets. |
| Severity scale | Plumb centralizes it. Nils, Wren and Fovea run their own. |

## Final Gate mode

The last stop before anything goes public: a TestFlight build, a screenshot set, the icon, a generated image, the preview video, listing text, a release note, a website or social post. Input is a finished artifact. No party, no pipeline: a fast written verdict.

Three checks, in order. A fail at check 1 stops the gate.

1. **Claims** (Kestrel, then Sol): every line, including on-image text, captions, keywords, subtitle and What's New, against the charter's claims law. Quote each hit.
2. **Brand** (Kestrel, Indigo, Wren): tokens, type, the locked look, and the channel's own spec (current Apple screenshot sizes, safe areas, character limits).
3. **Taste** (lane owner: Ravi for video, Wren and Indigo for stills, Sol for copy, Plumb and Fovea for screens): does it look current and recognizably this product, or AI-generic? Would the charter's user stop for it?

**Sally rules:** `PASS`, `PASS WITH FIXES` (small, listed, no re-gate needed) or `FAIL` (back to the author; re-gate after the fix).

Write the verdict to `design/council/gate/<date>-<surface>-<slug>.md`:

```
verdict: PASS | PASS WITH FIXES | FAIL
artifact: <what, which surface, who made it>
claims: <ok | each hit quoted, with the claims rule number>
brand: <ok | issues>
taste: <ok | issues, which member, why>
fixes: <numbered, each one concrete>
```

## Non-negotiables

- The charter is the only source of project facts. No charter, no review.
- Brand law outranks every upstream skill's house style. Claims law outranks everything, including Sally.
- Council review is advice. The owner authorizes every submission, release and price.
- Cite the skill file behind any claim. Evidence, not taste.
