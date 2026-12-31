# Changelog

## 1.4.0

- New skill `ios-game-market-test`: plan a small paid ad test for an iOS game, read the result with honest ranges, and re-test after one fix. It comes with sourced iOS benchmarks, a calculator and a one-page test card. A person approves all spending.

## 1.3.0

- One setup script: `setup.sh` installs the public skills and writes the MCP servers. A source that fails is listed at the end, not fatal.
- Kit, Lux and Tess now read the platforms chosen in `bmad setup apple`.
- The Design Council's reference repos download with one script into fixed folders, and `impeccable` is installed for Hollis.
- Kit's catalog maps the Xcode 27 skills (App Intents, Foundation Models, accessibility, testing, xctrace).
- Reel's skills say plainly when no render engine is present and stop at prompts and timelines.
- `16-social-carousel` no longer reads a BMad 6 config file.
- `pr-style`: simulator capture steps added; eight unrelated one-off scripts removed.
- Tess: the test time limit uses `xcodebuild` options that exist on macOS.
- Logos resized; the repo is 4 MB smaller. README rewritten around one install path and the workflow.

## 1.2.0

- `pr-style` is now part of the module rules, the help routes and the setup tour, and has its own README section.

## 1.1.0

- Public release.
- The Apple-written Xcode 27 skills now install from `artemnovichkov/xcode-skills` (22 skills, up from 5).
- The Seedance video style skills (`01` to `15`) now install from their author's repo at a pinned commit.
- `setup-mcp.sh` adds the Code with Beto MCP only with `--codewithbeto`.
- Added `LICENSE`, `THIRD_PARTY_NOTICES.md` and `.claude-plugin/marketplace.json`.

## 1.0.0

- First version: Kit, Lux, Reel, Tess, the Design Council, the Kit framework catalog, and the install scripts.
