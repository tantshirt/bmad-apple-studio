#!/usr/bin/env bash
# Writes the project's .mcp.json with the Apple MCP servers, keeping any
# servers already there. Run from the project root.
#
#   xcode       Apple's own Xcode MCP (builds, previews, docs search). Needs Xcode open.
#   apple-docs  sosumi.ai, a hosted Apple docs search. Works when Xcode is closed.
#
# Optional: pass --codewithbeto to also add the Code with Beto MCP once for all
# projects (user scope). It needs a codewithbeto.dev account: run /mcp in
# Claude Code afterwards and log in.
#
# Usage: bash setup-mcp.sh [--codewithbeto]
set -euo pipefail
WANT_CWB=0
[[ "${1:-}" == "--codewithbeto" ]] && WANT_CWB=1

XCODE_DEV=""
for app in /Applications/Xcode*.app; do
  [[ -x "$app/Contents/Developer/usr/bin/mcpbridge" ]] && XCODE_DEV="$app/Contents/Developer"
done
if [[ -z "$XCODE_DEV" ]]; then
  echo "No Xcode with mcpbridge found in /Applications. Skipping the xcode server."
fi

python3 - "$XCODE_DEV" <<'PY'
import json, os, sys
dev = sys.argv[1]
path = ".mcp.json"
data = json.load(open(path)) if os.path.exists(path) else {}
servers = data.setdefault("mcpServers", {})
if dev:
    servers["xcode"] = {"command": "xcrun", "args": ["mcpbridge"], "env": {"DEVELOPER_DIR": dev}}
servers["apple-docs"] = {"type": "http", "url": "https://sosumi.ai/mcp"}
json.dump(data, open(path, "w"), indent=2)
open(path, "a").write("\n")
print("Wrote .mcp.json:", ", ".join(servers))
PY

if [[ "$WANT_CWB" == 1 ]] && command -v claude >/dev/null 2>&1; then
  if ! claude mcp get codewithbeto >/dev/null 2>&1; then
    claude mcp add --transport http --scope user codewithbeto https://mcp.codewithbeto.dev \
      && echo "Added codewithbeto for all projects. Log in once: /mcp, then pick codewithbeto."
  fi
fi
