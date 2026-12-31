<p align="center"><img src="assets/logo.png" width="160" alt="Apple Studio logo"></p>

# Apple Studio for BMad

A [BMad Method 7](https://github.com/bmad-code-org/BMAD-METHOD) module for building Apple apps with Claude Code. Add it to a project and you get four Apple agents, the Design Council, and about 230 skills: every Apple framework, Xcode 27, SwiftUI, App Store launch, and launch content.

It holds no app code. Your project brings the product; the module brings the team.

## Why this exists

Every new Apple app meant setting up the same agents, Apple skills, MCP servers and launch checklist by hand. This module is that setup, packaged once. It is the workflow I ship my own iOS apps with.

Most of the skills are written by other people and [credited below](#credits). What this module adds is the team around them: the agents, the framework catalog, the Design Council, and one script that installs and connects it all.

## Install

In a new app folder:

```bash
mkdir MyApp && cd MyApp && git init
npx bmad-method install -m method,tantshirt/bmad-apple-studio/skills -t claude-code -y
bash .claude/skills/bmod-apple/scripts/setup.sh
```

Already have BMad 7 in the project? Replace the second line with:

```bash
npx skills add tantshirt/bmad-apple-studio --skill '*' -a claude-code
```

Then open Claude Code in the folder:

1. Approve the `xcode` and `apple-docs` MCP servers when asked.
2. Say `bmad setup apple`. It asks which Apple platforms the app targets.
3. Plan with BMad as usual, and ask Kit what the app needs.

**Needs:** Claude Code, Node 20+, Python 3, git, [uv](https://docs.astral.sh/uv/). Xcode 26.3 or later for the Xcode MCP. `brew install asc` for App Store work.

`setup.sh` takes two options: `--global` installs the public skills for all your projects, and `--codewithbeto` adds the Code with Beto MCP (needs a codewithbeto.dev account). It is safe to run again.

## The workflow

| Step | Who | You say |
|---|---|---|
| 1. Plan | BMad's Mary, John, Winston | "Let's write the PRD" |
| 2. Pick frameworks | **Kit** | "Kit, can my app do X?" |
| 3. Design and review | **Design Council** | "Council review of this screen" |
| 4. Build | BMad's Amelia | "Build the next story" |
| 5. Test | **Tess** | "Tess, test build 12 on iPad" |
| 6. Ship | **Lux** | "Lux, ship this to TestFlight" |
| 7. Promote | **Reel** | "Reel, make a 15-second ad" |

## The agents

- **Kit**, Apple frameworks expert. Holds a catalog of all 401 technologies on Apple's developer site. Maps each feature to frameworks, loads the matching skill, checks the API in Apple's docs, and lists the OS minimum, entitlements, plist keys and review risk before any code is written.
- **Lux**, App Store launch lead. Readiness checks, App Review prep, metadata, ASO, screenshots, prices and featuring nominations, through Xcode and the [`asc`](https://github.com/rorkai/App-Store-Connect-CLI) CLI. Lux prepares; **you press Submit**.
- **Reel**, content director. Preview videos, ads, walkthroughs, carousels and stills that show the real app. Reel writes the prompts, scripts and timelines; you render them in your own tools. A sample and a price come before any paid generation.
- **Tess**, tester. Writes the test plan, runs the app on simulators one epic at a time, and reports findings with screenshots. She does not fix them.
- **Design Council** (`design-council`). Nine design reviewers judged by Sally, BMad's UX designer. It writes a charter from your PRD, reviews screens, and runs a Final Gate on anything public. `ui-auditor` scores a screen against Apple's accessibility baseline.

Party mode groups: `design-council` and `apple-team` (John, Winston, Kit, Sally, Lux, Reel, Tess).

## Testing an iOS game with a little ad money

`ios-game-market-test` answers two questions before you build more of a game: do strangers install it cheaply, and do they come back the next day?

1. **Plan:** one country, one ad channel, one version. The pass and fail lines are written down before any money is spent.
2. **Read:** a range beside every result, and "not enough data" when that is the honest answer.
3. **Re-test:** one fix at a time, compared with the last round.

It prepares campaigns. A person approves every launch, budget and increase.

## Writing PRs

Every agent writes PRs and commits with `pr-style`:

1. A plain-verb title about what the user gets (`Let players undo the last move`, not `feat: undo stack`).
2. Four answers in order: what changes for the user, what changed in the code, how we know it works, what is still open.
3. Before and after screenshots and GIFs, captured from the simulator.
4. Exact test results and a **Not verified** line, so nothing is claimed that wasn't checked.
5. One clear ask for the reviewer. No AI attribution.

A repo's own PR template still wins on structure.

## What gets installed

**From this repo (24 skills):**

| Area | Skills |
|---|---|
| Agents | `apple-agent-kit`, `apple-agent-launch`, `apple-agent-studio`, `apple-agent-tester` |
| Design | `design-council`, `ui-auditor`, `theming`, `app-icon`, `cwb-mobile-ui` |
| Product and shipping | `cwb-ship-coach`, `cwb-onboarding`, `cwb-monetization`, `cwb-local-first`, `cwb-app-launch`, `cwb-ai-image-flow`, `local-build`, `ios-game-market-test` |
| Content | `studio`, `studio-director`, `image-gpt2`, `16-social-carousel`, `17-cinematic-scene-workflow`, `18-hyperframes-assembly` |
| Writing | `pr-style` |

**From their own repos, by `setup.sh` (about 210 skills):**

| Source | Skills |
|---|---|
| artemnovichkov/xcode-skills | 22 Xcode 27 skills written by Apple: SwiftUI, Siri, Foundation Models, App Intents, accessibility, localization, xctrace |
| dpearson2699/swift-ios-skills | 98: every major framework (MusicKit, PencilKit, HealthKit, WeatherKit, RealityKit...), Swift, testing, App Store review |
| twostraws/SwiftUI-Agent-Skill | `swiftui-pro` |
| truongduy2611/app-store-preflight-skills | `app-store-preflight-skills` |
| appeeky/aso-skills | 9: ASO audit, keywords, metadata, screenshots, preview video, events, product pages, paywalls, Search Ads |
| rshankras/claude-code-apple-skills | 13: privacy manifests, featuring, rejections, What's New, SF Symbols, store assets, watchOS, visionOS, macOS |
| remotion-dev/skills | `remotion-best-practices` |
| pbakaus/impeccable | `impeccable` |
| cth9191/higgsfield-seedance2 | 15 Seedance video styles, `01-cinematic` to `15-real-estate` |
| `asc install-skills` | 25 App Store Connect skills (always installed for all projects) |

**MCP servers, written to the project's `.mcp.json`:**

| Server | What it gives |
|---|---|
| `xcode` | Apple's Xcode MCP (`xcrun mcpbridge`): builds, previews, documentation search. Needs Xcode open. |
| `apple-docs` | [sosumi.ai](https://sosumi.ai) Apple docs search. Works when Xcode is closed. |

## Keep it current

```bash
npx skills update                                   # this module and the public skills
uv run .claude/skills/apple-agent-kit/scripts/build_catalog.py   # Kit's catalog, after WWDC
```

Today 129 of the 401 technologies have a skill. The rest are mostly system, driver and server APIs; Kit answers those from Apple's docs and says so. To map a technology to a new skill, add it to `SKILL_MAP` in `build_catalog.py`.

## Limits

- Built and tested with Claude Code. The scripts install into `.claude/skills`.
- Reel's skills can export a Production Pack for a separate render engine that is not in this repo. Without it you get prompts, scripts and timelines, not rendered video.
- The Seedance style skills are copied from their author's repo at a pinned commit, so `npx skills update` does not update them. Run `setup.sh` again to refresh.

## Credits

Thank you to the people whose skills this module installs or adapts:

- [Code with Beto](https://github.com/Code-with-Beto/skills) (MIT): the `cwb-*`, `app-icon`, `local-build` and `theming` skills in this repo, trimmed to Apple only. License in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
- Apple, for the Xcode 27 agent skills, installed from [artemnovichkov/xcode-skills](https://github.com/artemnovichkov/xcode-skills).
- [dpearson2699](https://github.com/dpearson2699/swift-ios-skills), [Paul Hudson](https://github.com/twostraws/SwiftUI-Agent-Skill), [truongduy2611](https://github.com/truongduy2611/app-store-preflight-skills), [appeeky](https://github.com/appeeky/aso-skills), [rshankras](https://github.com/rshankras/claude-code-apple-skills), [Remotion](https://github.com/remotion-dev/skills), [Paul Bakaus](https://github.com/pbakaus/impeccable), [cth9191](https://github.com/cth9191/higgsfield-seedance2) and the [asc CLI](https://github.com/rorkai/App-Store-Connect-CLI), installed from their own repos under their own licenses.
- The Design Council members argue from [emilkowalski/skills](https://github.com/emilkowalski/skills), [ConardLi/garden-skills](https://github.com/ConardLi/garden-skills), [elayadesign/ai-design-skills](https://github.com/elayadesign/ai-design-skills), [MengTo/Skills](https://github.com/MengTo/Skills), [jakubkrehel/skills](https://github.com/jakubkrehel/skills), [codeswithroh/tastemaker](https://github.com/codeswithroh/tastemaker) and [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills), cloned into your project on first use.
- [sosumi.ai](https://sosumi.ai) for the Apple docs MCP, and [BMad Method](https://github.com/bmad-code-org/BMAD-METHOD).

## License

MIT for the work in this repo (see [`LICENSE`](LICENSE)). Skills installed from other repos keep their own licenses.
