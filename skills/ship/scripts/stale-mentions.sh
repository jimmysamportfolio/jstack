#!/usr/bin/env bash
# List mentions left behind of names this branch removed or renamed.
# Usage: stale-mentions.sh [base]   (default: the remote's default branch, else main)
set -euo pipefail

base="${1:-$(git symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null || echo main)}"
merge_base="$(git merge-base "$base" HEAD)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
def='(function|class|const|let|type|interface|enum|def)[[:space:]]+'

{
  git diff --name-status -M "$merge_base" HEAD | awk -F'\t' '$1 ~ /^(D|R)/ {print $2}' |
    sed -E 's#.*/##; s#\.[^.]+$##'
  git diff -U0 "$merge_base" HEAD | grep -E '^-[^-]' |
    sed -nE "s/^-(export[[:space:]]+)?(default[[:space:]]+)?(async[[:space:]]+)?${def}([A-Za-z_][A-Za-z0-9_]{3,}).*/\\5/p" || true
} | { grep -vxE 'index|main|utils|types|test|spec|README|helpers|constants' || true; } | sort -u > "$tmp/removed"

top='(export[[:space:]]+)?(default[[:space:]]+)?(async[[:space:]]+)?'
git grep -hoE "^${top}${def}[A-Za-z_][A-Za-z0-9_]{3,}" HEAD -- . 2>/dev/null |
  sed -E "s/^${top}${def}//" | sort -u > "$tmp/defined" || true
comm -23 "$tmp/removed" "$tmp/defined" > "$tmp/gone"

if [ ! -s "$tmp/gone" ]; then
  echo "No mentions left of removed or renamed names."
  exit 0
fi

git grep -nwF -f "$tmp/gone" HEAD -- . ':!*.lock' ':!*lock.json' ':!*lock.yaml' 2>/dev/null |
  sed 's#^HEAD:##' > "$tmp/hits" || true

if [ ! -s "$tmp/hits" ]; then
  echo "No mentions left of removed or renamed names."
  exit 0
fi

while read -r name; do
  lines="$(grep -wF -- "$name" "$tmp/hits" | head -5 || true)"
  [ -n "$lines" ] && { echo "$name"; echo "$lines" | sed 's/^/  /'; }
done < "$tmp/gone"
exit 0
