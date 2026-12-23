#!/usr/bin/env bash
# Installs the public Apple skills this module builds on, into the current project.
# They come from their own repos (pinned by the skills lock file), so they stay
# up to date with `npx skills update` and are never copied into this repo.
#
# Usage: bash install-pack.sh [--global]
set -euo pipefail

SCOPE="-p"; DEST=".claude/skills"
[[ "${1:-}" == "--global" ]] && SCOPE="-g" && DEST="$HOME/.claude/skills"
ADD=(npx -y skills@latest add "$SCOPE" -a claude-code -y --no-telemetry)

echo "1/8 Xcode 27 skills from Apple (artemnovichkov mirror, 22 skills)"
"${ADD[@]}" artemnovichkov/xcode-skills -s '*'

echo "2/8 Apple framework skills (dpearson2699, ~98 skills)"
"${ADD[@]}" dpearson2699/swift-ios-skills -s '*'

echo "3/8 SwiftUI review (twostraws)"
"${ADD[@]}" twostraws/SwiftUI-Agent-Skill -s swiftui-pro

echo "4/8 App Store preflight"
"${ADD[@]}" truongduy2611/app-store-preflight-skills

echo "5/8 ASO and store growth (appeeky)"
"${ADD[@]}" appeeky/aso-skills -s aso-audit -s apple-search-ads -s keyword-research \
  -s metadata-optimization -s screenshot-optimization -s app-preview-video \
  -s in-app-events -s custom-product-pages -s paywall-optimization

echo "6/8 Shipping gaps (rshankras)"
"${ADD[@]}" rshankras/claude-code-apple-skills -s privacy-manifests -s featuring-nomination \
  -s rejection-handler -s review-prompt -s whats-new -s sf-symbols -s app-store-assets \
  -s permission-priming -s account-deletion -s privacy-policy -s watchOS -s visionos \
  -s macos-tahoe-apis

echo "7/8 Video (Remotion)"
"${ADD[@]}" remotion-dev/skills -s remotion-best-practices

echo "8/8 Seedance video style skills (cth9191, 15 skills)"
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
print(f"Copied {done} Seedance skills into {dest}")
PY
else
  echo "Could not fetch $SEEDANCE_REPO; skipping the Seedance skills"
fi
rm -rf "$TMP"

if command -v asc >/dev/null 2>&1; then
  echo "App Store Connect CLI found: adding its skill pack"
  asc install-skills || echo "asc install-skills failed; run it by hand later"
else
  echo "App Store Connect CLI not found. Install: brew install asc"
fi

echo "Done. Run: npx skills ls"
