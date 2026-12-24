#!/usr/bin/env bash
# One-time setup for a project, run from the project root:
#   1. installs the public Apple skills (install-pack.sh)
#   2. writes the Apple MCP servers to .mcp.json (setup-mcp.sh)
#
# Usage: bash setup.sh [--global] [--codewithbeto]
#   --global        install the skills for all projects, not only this one
#   --codewithbeto  also add the Code with Beto MCP (needs an account)
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PACK=(); MCP=()
for arg in "$@"; do
  case "$arg" in
    --global) PACK+=("$arg") ;;
    --codewithbeto) MCP+=("$arg") ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done
bash "$HERE/install-pack.sh" ${PACK[@]+"${PACK[@]}"}; pack=$?
bash "$HERE/setup-mcp.sh" ${MCP[@]+"${MCP[@]}"}; mcp=$?
echo
if (( pack == 0 && mcp == 0 )); then
  echo "Apple Studio is set up. Open Claude Code here, approve the MCP servers, and say: bmad setup apple"
else
  echo "Setup finished with problems (see above). Run this script again after fixing them."
  exit 1
fi
