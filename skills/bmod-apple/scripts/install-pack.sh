#!/usr/bin/env bash
# Installs the public skills this module builds on. They come from their own
# repos, so `npx skills update` keeps them current and their licenses stay
# with them. Safe to run again. A source that fails is skipped and listed at
# the end.
#
# Usage: bash install-pack.sh [--global]
#   --global  install for all projects (~/.claude/skills) instead of this one
set -uo pipefail

SCOPE="-p"; DEST=".claude/skills"
[[ "${1:-}" == "--global" ]] && SCOPE="-g" && DEST="$HOME/.claude/skills"
FAILED=()

add() {  # add "<label>" <repo> [skills CLI flags]
  local label="$1"; shift
  echo "== $label"
  npx -y skills@latest add "$SCOPE" -a claude-code -y --no-telemetry "$@" >/dev/null 2>&1 \
    && echo "   ok" || { echo "   FAILED"; FAILED+=("$label"); }
}

add "Xcode 27 skills written by Apple (22)"    artemnovichkov/xcode-skills -s '*'
add "Apple framework skills (98)"              dpearson2699/swift-ios-skills -s '*'
add "SwiftUI review"                           twostraws/SwiftUI-Agent-Skill -s swiftui-pro
add "App Store preflight"                      truongduy2611/app-store-preflight-skills
add "ASO and store growth (9)"                 appeeky/aso-skills -s aso-audit -s apple-search-ads \
  -s keyword-research -s metadata-optimization -s screenshot-optimization -s app-preview-video \
  -s in-app-events -s custom-product-pages -s paywall-optimization
add "Shipping (13)"                            rshankras/claude-code-apple-skills -s privacy-manifests \
  -s featuring-nomination -s rejection-handler -s review-prompt -s whats-new -s sf-symbols \
  -s app-store-assets -s permission-priming -s account-deletion -s privacy-policy -s watchOS \
  -s visionos -s macos-tahoe-apis
add "Video in code (Remotion)"                 remotion-dev/skills -s remotion-best-practices
add "UI polish and audit (impeccable)"         pbakaus/impeccable -s impeccable

echo "== Seedance video style skills (15)"
# Fetched from the author's repo at a pinned commit. Their frontmatter names
# don't match the folder names and some descriptions break YAML, which makes
# the skills CLI skip them, so they are copied and fixed here instead.
SEEDANCE_REPO="https://github.com/cth9191/higgsfield-seedance2"
SEEDANCE_COMMIT="a13b62e3a9a935f3c61bceeffcaf33d1a6066649"
TMP="$(mktemp -d)"
if git clone -q "$SEEDANCE_REPO" "$TMP/seedance" && git -C "$TMP/seedance" checkout -q "$SEEDANCE_COMMIT"; then
  mkdir -p "$DEST"
  python3 - "$TMP/seedance/skills" "$DEST" <<'PY'
import pathlib, re, shutil, sys
src, dest = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
done = 0
for d in sorted(src.iterdir()):
    if not re.match(r"(0[1-9]|1[0-5])-", d.name):
        continue
    out = dest / d.name
    shutil.rmtree(out, ignore_errors=True)
    shutil.copytree(d, out)
    for f in out.rglob("SKILL.md"):
        text = f.read_text()
        text = re.sub(r"^name: .*$", f"name: {d.name}", text, count=1, flags=re.M)
        def quote(m):
            v = m.group(1).strip()
            if v.startswith(("'", '"')):
                return m.group(0)
            return "description: '" + v.replace("'", "''") + "'"
        text = re.sub(r"^description: (.*)$", quote, text, count=1, flags=re.M)
        f.write_text(text)
    done += 1
print(f"   ok ({done} copied into {dest})")
PY
else
  echo "   FAILED"; FAILED+=("Seedance video style skills")
fi
rm -rf "$TMP"

echo "== App Store Connect skills (25, always installed for all projects)"
if command -v asc >/dev/null 2>&1; then
  asc install-skills >/dev/null 2>&1 && echo "   ok" || { echo "   FAILED"; FAILED+=("asc skills (run: asc install-skills)"); }
else
  echo "   skipped: asc not found. Install it with: brew install asc, then run this again"
fi

if (( ${#FAILED[@]} )); then
  echo; echo "Not installed (check your network, then run this script again):"
  printf '  - %s\n' "${FAILED[@]}"
  exit 1
fi
echo "Done. List them with: npx skills ls"
