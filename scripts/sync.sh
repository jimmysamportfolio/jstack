#!/bin/bash
# Mirror local skills into this marketplace repo, then commit and push any change.
# The local folders stay the source of truth. Edit them, not the copies here.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$REPO/plugins/personal-skills/skills"

# name=source folder. Add a line to publish another skill.
SKILLS=(
  "impeccable=$HOME/.agents/skills/impeccable"
  "axi=$HOME/.agents/skills/axi"
  "find-skills=$HOME/.agents/skills/find-skills"
  "socratic-tutor=$HOME/.claude/skills/socratic-tutor"
)

mkdir -p "$DEST"
wanted=()
for entry in "${SKILLS[@]}"; do
  name="${entry%%=*}"; src="${entry#*=}"
  if [ ! -f "$src/SKILL.md" ]; then
    echo "skip $name: no SKILL.md at $src" >&2
    continue
  fi
  wanted+=("$name")
  rsync -a --delete --copy-links --exclude '.DS_Store' "$src/" "$DEST/$name/"
done

# Drop skills that were removed from the list.
for dir in "$DEST"/*/; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"
  [[ " ${wanted[*]} " == *" $name "* ]] || rm -rf "$dir"
done

cd "$REPO"
git add -A
if git diff --cached --quiet; then
  echo "no changes"
  exit 0
fi
git commit -q -m "Sync skills $(date -u +%Y-%m-%dT%H:%MZ)"
git push -q
echo "pushed $(git rev-parse --short HEAD)"
