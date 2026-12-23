---
name: bmod-apple
description: 'Required bmod metadata for the Apple Studio module. Never invoke this skill.'
---
This folder is the Apple Studio module's record, not something to run. Invoke the `bmad` skill with `setup apple`; it sets the module up if it never was, and otherwise reports its state.

After setup, run these two once per project, from the project root:

1. `bash {skill-root}/scripts/install-pack.sh` installs the public Apple skills (frameworks, SwiftUI, ASO, shipping).
2. `bash {skill-root}/scripts/setup-mcp.sh` writes `.mcp.json` with Xcode's MCP and the Apple docs MCP.
