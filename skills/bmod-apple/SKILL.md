---
name: bmod-apple
description: 'Required bmod metadata for the Apple Studio module. Never invoke this skill.'
---
This folder is the Apple Studio module's record, not something to run. Invoke the `bmad` skill with `setup apple`; it sets the module up if it never was, and otherwise reports its state.

One script finishes the setup, once per project, from the project root: `bash {skill-root}/scripts/setup.sh`. It installs the public Apple skills and writes the Xcode and Apple docs MCP servers to `.mcp.json`.
