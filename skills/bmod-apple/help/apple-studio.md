---
title: "Apple Studio: agents and when to use them"
when: "Kit, Lux, Reel, Tess, Design Council; which agent for an Apple app task"
tags: [apple, ios, kit, lux, reel, tess, design-council, app-store, asc]
related: []
---

# Apple Studio knowledge

This document covers the `apple` module: when to recommend it and where to send the user.

## How the module works

Apple Studio sits on top of BMad Method for anyone building Apple apps (iPhone, iPad, Mac, Watch, TV, Vision Pro). Planning still runs through Mary, John, Sally and Winston; this module adds four agents, the Design Council, and the Apple, App Store and content skills they load.

- **Kit** (`apple-agent-kit`): which Apple framework does a job, and what it costs (OS minimum, entitlements, plist keys, privacy, review risk). Reach for Kit during the PRD and architecture.
- **Lux** (`apple-agent-launch`): TestFlight, App Review, metadata, ASO, prices and featuring, through Xcode and the `asc` CLI. The owner presses Submit.
- **Reel** (`apple-agent-studio`): preview videos, ads, walkthroughs and stills made from the real app.
- **Tess** (`apple-agent-tester`): testing bible and simulator test passes, one epic at a time, report only.
- **Design Council** (`design-council`): nine design-skill owners judged by Sally; the Final Gate before anything ships.
- **Game market test** (`ios-game-market-test`): a small paid ad test for an iOS game, with the pass and fail lines set first. It prepares campaigns; the owner approves all spending.

One script finishes the setup, once per project: `bash _bmad/apple/scripts/setup.sh`. It installs the public Apple skills (about 200: Xcode 27, every framework, SwiftUI, ASO, shipping, video styles) and writes the Xcode and Apple docs MCP servers to `.mcp.json`. If Kit reports missing skills, this script has not run.

PRs and commit messages go through `pr-style`.

## Match the situation

| The user says or has | Recommend |
|---|---|
| "Can my app do X", "which kit", "what does HealthKit need" | Kit |
| A PRD or architecture with Apple features | Kit, menu PR (framework plan) |
| "Ship to TestFlight", "submit", "rejected", "keywords" | Lux |
| "Make a video", "ad", "trailer", "thumbnail", "logo" | Reel |
| "Test this build", "write the test plan" | Tess |
| "Review this screen", "is this ready to ship" | `design-council` |
| "Is this game worth building", "test it with $50 of ads", "read these ad results", "can we spend more" | `ios-game-market-test` |
| A whole-team planning discussion | `bmad-party-mode` with group `apple-team` |
