<p align="center"><img src="assets/logo.png" width="160" alt="Apple Studio logo"></p>

# Apple Studio for BMad

A BMad Method 7 module for building Apple apps. Add it to a new app folder after BMad and you get four Apple agents, the Design Council, and about 230 skills: every Apple framework, Xcode 27, SwiftUI, App Store launch, and video content.

It holds no app code. Every project brings its own product; the module brings the team.

## Why this exists

Every new Apple app meant setting up the same agents, the same Apple skills, the same MCP servers and the same launch checklist by hand. This module is that setup, packaged once. It is the workflow I ship my own iOS apps with: plan with BMad, ask Kit which frameworks a feature needs, review screens with the Design Council, test with Tess, ship with Lux, and make the launch content with Reel.

Most of the skills are written by other people and credited below. What this module adds is the Apple team around them: the agents, the framework catalog, the Design Council, and one command that installs and connects it all.

## Start a new app

```bash
mkdir MyApp && cd MyApp && git init
npx bmad-method install -m method,tantshirt/bmad-apple-studio/skills -t claude-code -y
bash .claude/skills/bmod-apple/scripts/install-pack.sh
bash .claude/skills/bmod-apple/scripts/setup-mcp.sh
```

Already have BMad 7 in the project? Add only this module:

```bash
npx skills add tantshirt/bmad-apple-studio --skill '*' -a claude-code
```

Then ask the BMad Agent for `bmad setup apple`, and run the two scripts above. Pin a release with `tantshirt/bmad-apple-studio#v1.2.0`.

Needs: Node 20+, Python 3, git, Claude Code. For the Xcode MCP: Xcode 26.3 or later. For App Store work: `brew install asc`.

Then open Claude Code in the folder:

1. Approve the `xcode` and `apple-docs` MCP servers when asked. This happens once per project.
2. Say `bmad setup`. It asks which Apple platforms the app targets.
3. Start planning with Mary or John as usual, and ask Kit what the app needs.

The installer reports three missing skills (`swiftui-pro`, `storekit`, `app-store-review`) until the pack script runs. That is expected.

## The agents

| Agent | Ask for | What they do |
|---|---|---|
| Kit | "Kit, can my app do X?" | Knows all 401 technologies on Apple's developer site. Maps each feature to frameworks, loads the matching skill, checks the API in Apple's docs, and lists the OS minimum, entitlements, plist keys and review risk. |
| Lux | "Lux, ship this to TestFlight" | Readiness checks, App Review prep, metadata, ASO, screenshots, prices and featuring nominations, through Xcode and the `asc` CLI. **Lux prepares; you press Submit.** |
| Reel | "Reel, make a 15-second ad" | Preview videos, short ads, walkthroughs, carousels and stills made from the real app, routed through the studio skills. Shows a sample and a price before any paid generation. |
| Tess | "Tess, test build 12 on iPad" | Writes the testing bible and runs simulator passes, one epic at a time. Reports findings with screenshots and does not fix them. |

Every agent writes PRs and commits with **`pr-style`** (see [Writing PRs](#writing-prs)).

The **Design Council** (`design-council`) is nine design-skill owners judged by Sally, BMad's UX designer. It writes a charter from your PRD, reviews screens, and runs the Final Gate on anything public. Party groups: `design-council` and `apple-team` (John, Winston, Kit, Sally, Lux, Reel, Tess).

## What gets installed

**In this repo (23 skills, installed by BMad):**

- Agents: `apple-agent-kit`, `apple-agent-launch`, `apple-agent-studio`, `apple-agent-tester`
- Design: `design-council`, `ui-auditor`, `theming`, `app-icon`, `cwb-mobile-ui`
- Product and shipping (Code with Beto skills, trimmed to Apple only): `cwb-ship-coach`, `cwb-onboarding`, `cwb-monetization`, `cwb-local-first`, `cwb-app-launch`, `cwb-ai-image-flow`, `local-build`
- Content: `studio`, `studio-director`, `image-gpt2`, `16-social-carousel`, `17-cinematic-scene-workflow`, `18-hyperframes-assembly`
- Writing: `pr-style`

**From their own repos (installed by `install-pack.sh`, about 200 skills):**

| Source | Skills |
|---|---|
| artemnovichkov/xcode-skills | All 22 Xcode 27 skills written by Apple: SwiftUI specialist, Siri integration, Siri evaluations, app resizability, device interaction, Foundation Models, App Intents, accessibility, localization, xctrace |
| dpearson2699/swift-ios-skills | All 98: every major framework (MusicKit, PencilKit, PaperKit, HealthKit, WeatherKit, RealityKit...), SwiftUI, Swift, testing, App Store review |
| twostraws/SwiftUI-Agent-Skill | `swiftui-pro` |
| truongduy2611/app-store-preflight-skills | `app-store-preflight-skills` |
| appeeky/aso-skills | 9: ASO audit, keywords, metadata, screenshots, preview video, in-app events, product pages, paywalls, Search Ads |
| rshankras/claude-code-apple-skills | 13: privacy manifests, featuring, rejections, review prompt, What's New, SF Symbols, store assets, permissions, account deletion, privacy policy, watchOS, visionOS, macOS Tahoe |
| remotion-dev/skills | `remotion-best-practices` |
| cth9191/higgsfield-seedance2 | 15 Seedance video styles, `01-cinematic` to `15-real-estate`, pinned to one commit, with their frontmatter fixed on copy |
| `asc install-skills` | 25 App Store Connect skills, installed globally |

These stay in their own repos so `npx skills update` keeps them current and their licenses stay with them. `install-pack.sh --global` puts them in `~/.claude/skills` for all projects instead.

## Writing PRs

`pr-style` writes PR titles, PR bodies and commit messages in one plain voice. Say "open a PR" or "write the commit message" and it:

1. Writes a plain-verb title about what the user gets (`Let players undo the last move`, not `feat: undo stack`).
2. Answers four questions in order: what changes for the user, what changed in the code, how we know it works, what is still open.
3. Adds before/after screenshots and GIF recordings, captured with its Playwright scripts and pushed to a `pr-assets-*` branch.
4. Lists exact test results and a **Not verified** line, so nothing is claimed that wasn't checked.
5. Ends with one clear ask for the reviewer, and never mentions AI tools or adds AI attribution.

It picks one of four skeletons (feature, fix with evidence, incident, review fixes) from `references/skeletons.md`. A repo's own PR template still wins on structure. The capture scripts need `npm install` in `skills/pr-style/scripts` once (Playwright).

## MCP servers

| Server | Scope | What it gives |
|---|---|---|
| `xcode` | Project (`.mcp.json`) | Apple's own Xcode MCP (`xcrun mcpbridge`, Xcode 27.2): builds, previews, documentation search. Needs Xcode open. |
| `apple-docs` | Project (`.mcp.json`) | sosumi.ai Apple docs search. Works when Xcode is closed. |
| `codewithbeto` | User (all projects), optional | Code with Beto guides and course material. Add with `setup-mcp.sh --codewithbeto`, then log in once with `/mcp`. Needs a codewithbeto.dev account. |

Kit uses `xcode` or `apple-docs` before stating any API, OS version or entitlement.

Reel's generation lane (`studio`, `studio-director`) can export a Production Pack for a separate render dashboard, which is not part of this repo. Without it, Reel writes the prompts, storyboards and timelines, and you run them in the tool you use.

## App Store Connect

Xcode archives and uploads. Everything after upload runs through the [`asc`](https://github.com/rorkai/App-Store-Connect-CLI) CLI: TestFlight groups, metadata, screenshots, prices, App Privacy, review submission and featuring nominations. Install with `brew install asc` and sign in once with `asc auth login`. Lux checks `asc auth doctor` on start.

## Keep the Kit catalog current

The catalog in `skills/apple-agent-kit/references/catalog.md` is generated from Apple's live technology list. After WWDC, or when a new skill lands:

```bash
uv run skills/apple-agent-kit/scripts/build_catalog.py
```

Map a new technology to a skill by adding it to `SKILL_MAP` in the same script. Today 129 of 401 technologies have a skill. The rest are system, driver and server APIs, and Kit answers them from the docs MCP and says so.

## Update a project

```bash
npx bmad-method update      # this module and BMad
npx skills update           # the public skills
```

## Checked

- `validate_manifests.py` from BMad 7.3: no errors.
- Fresh install in an empty folder with BMad 7.3.0, then the pack script. Every skill the Kit catalog names was present.
- `setup-mcp.sh` wrote both servers; `claude mcp list` showed them pending approval.

**Not verified:** an agent conversation end to end in someone else's setup, the Xcode MCP tools with Xcode open, and the Code with Beto MCP after login.

## Credits

Most of the skills here are other people's work. Thank you to:

- [Code with Beto](https://github.com/Code-with-Beto/skills) (MIT): the `cwb-*`, `app-icon`, `local-build` and `theming` skills in this repo, trimmed to Apple only. Their license is in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
- Apple, for the Xcode 27 agent skills, installed from [artemnovichkov/xcode-skills](https://github.com/artemnovichkov/xcode-skills).
- [dpearson2699](https://github.com/dpearson2699/swift-ios-skills), [Paul Hudson](https://github.com/twostraws/SwiftUI-Agent-Skill), [truongduy2611](https://github.com/truongduy2611/app-store-preflight-skills), [appeeky](https://github.com/appeeky/aso-skills), [rshankras](https://github.com/rshankras/claude-code-apple-skills), [Remotion](https://github.com/remotion-dev/skills), [cth9191](https://github.com/cth9191/higgsfield-seedance2) and the [asc CLI](https://github.com/rorkai/App-Store-Connect-CLI), installed from their own repos under their own licenses.
- [sosumi.ai](https://sosumi.ai) for the Apple docs MCP, and [BMad Method](https://github.com/bmad-code-org/BMAD-METHOD).

## License

MIT for the work in this repo (see [`LICENSE`](LICENSE)). Skills installed from other repos keep their own licenses.

Logo concepts are in `assets/logo-concepts/`.
