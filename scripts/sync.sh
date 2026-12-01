#!/bin/bash
# Mirror the skills listed below from ~/.agents/skills into this repo, then commit and push them.
# It touches only those folders, so jstack's own skills and any uncommitted work stay as they are.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$REPO/skills"

SKILLS=(
  "impeccable=$HOME/.agents/skills/impeccable"
  "axi=$HOME/.agents/skills/axi"
  "find-skills=$HOME/.agents/skills/find-skills"
  "socratic-tutor=$HOME/.agents/skills/socratic-tutor"
)

cd "$REPO"
branch="$(git symbolic-ref --short -q HEAD || true)"
if [ "$branch" != "main" ]; then
  echo "skip: checkout is on '${branch:-detached}', not main"
  exit 0
fi

paths=()
for entry in "${SKILLS[@]}"; do
  name="${entry%%=*}"; src="${entry#*=}"
  if [ ! -f "$src/SKILL.md" ]; then
    echo "skip $name: no SKILL.md at $src" >&2
    continue
  fi
  if [ "$(cd "$src" && pwd -P)" = "$(mkdir -p "$DEST/$name" && cd "$DEST/$name" && pwd -P)" ]; then
    echo "skip $name: source is this repo" >&2
    continue
  fi
  rsync -a --delete --copy-links --exclude '.DS_Store' "$src/" "$DEST/$name/"
  paths+=("skills/$name")
done

[ "${#paths[@]}" -gt 0 ] || { echo "nothing to sync"; exit 0; }

git add -A -- "${paths[@]}"
if git diff --cached --quiet -- "${paths[@]}"; then
  echo "no changes"
  exit 0
fi
git commit -q -m "Sync skills $(date -u +%Y-%m-%dT%H:%MZ)" -- "${paths[@]}"
git push -q origin main
echo "pushed $(git rev-parse --short HEAD)"
