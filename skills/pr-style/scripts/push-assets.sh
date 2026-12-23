#!/usr/bin/env bash
# Push PR media to an orphan branch pr-assets-<slug> and print embed URLs.
#   push-assets.sh <slug> <media-dir> [remote=origin]
# Run from inside the repo. Uses a temporary worktree and removes it afterwards.
set -euo pipefail
slug="${1:?usage: push-assets.sh <slug> <media-dir> [remote]}"
src="$(cd "${2:?media dir}" && pwd)"
remote="${3:-origin}"
branch="pr-assets-${slug}"

repo_url="$(git remote get-url "$remote")"
nwo="$(echo "$repo_url" | sed -E 's#(git@github.com:|https://github.com/)##; s#\.git$##')"
private="$(gh repo view "$nwo" --json isPrivate -q .isPrivate 2>/dev/null || echo false)"

wt="$(mktemp -d "${TMPDIR:-/tmp}/pr-assets.XXXXXX")"
cleanup() {
  git worktree remove --force "$wt" 2>/dev/null || rm -rf "$wt"
  git worktree prune
  git branch -D "$branch" >/dev/null 2>&1 || true
}
trap cleanup EXIT

if git ls-remote --exit-code --heads "$remote" "$branch" >/dev/null 2>&1; then
  git fetch -q "$remote" "$branch"
  git worktree add -q -B "$branch" "$wt" "$remote/$branch"
else
  git worktree add -q --detach "$wt"
  git -C "$wt" checkout -q --orphan "$branch"
  git -C "$wt" rm -rfq . >/dev/null 2>&1 || true
fi

rsync -a --exclude '*.webm' --exclude '.DS_Store' "$src"/ "$wt"/
git -C "$wt" add -A
git -C "$wt" commit -qm "Assets for ${slug} PR" || echo "No new files to commit"
git -C "$wt" push -q "$remote" "$branch"

echo "Pushed $branch to $nwo"
( cd "$wt" && git ls-files ) | sort | while read -r f; do
  if [ "$private" = "true" ]; then
    echo "https://github.com/$nwo/blob/$branch/$f?raw=true"
  else
    echo "https://raw.githubusercontent.com/$nwo/$branch/$f"
  fi
done
