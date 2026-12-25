#!/bin/bash
# Fails when a principle in jstack's SKILL.md is named by no workflow or helper skill,
# or when SKILL.md is too long to survive compaction whole.
set -euo pipefail

SKILLS="$(cd "$(dirname "$0")/.." && pwd)/skills"
MAIN="$SKILLS/jstack/SKILL.md"
MAX_BYTES=18000 # Claude Code keeps 5,000 tokens of a skill after compaction, about 3.6 bytes each

status=0
names="$(sed -n '/^## Principles$/,/^## Autonomy$/p' "$MAIN" | sed -n 's/^- `\([a-z-]*\)`: .*/\1/p')"
[ -n "$names" ] || { echo "no principles found in $MAIN" >&2; exit 1; }
for name in $names; do
  if ! grep -rqF --include='*.md' --exclude="SKILL.md" "\`$name\`" "$SKILLS/jstack" &&
     ! grep -rqF --include='SKILL.md' --exclude-dir=jstack "\`$name\`" "$SKILLS"; then
    echo "no workflow or helper skill names \`$name\`" >&2
    status=1
  fi
done

bytes="$(wc -c < "$MAIN" | tr -d ' ')"
if [ "$bytes" -gt "$MAX_BYTES" ]; then
  echo "SKILL.md is $bytes bytes, over $MAX_BYTES" >&2
  status=1
fi
[ "$status" -eq 0 ] && echo "check-principles: $(echo "$names" | wc -l | tr -d ' ') principles, SKILL.md $bytes bytes"
exit "$status"
