#!/bin/bash
# Fails when a jstack skill names a model, reasoning level, subagent type or harness.
# delegate and automate may name T3 tools. plain-writing may point at ~/.claude/voice.md.
set -euo pipefail

SKILLS="${1:-$(cd "$(dirname "$0")/.." && pwd)/skills}"
MIRRORED=" impeccable axi find-skills socratic-tutor "
T3_ALLOWED=" delegate automate "

BANNED='\b(claude|opus|sonnet|haiku|fable|gemini|grok|llama|mistral|deepseek|kimi|xhigh|subagent_type|generalpurpose|poteto|pstack|comment-sicko|cursor|cursor-team-kit|bugbot|todolist|todo_write|askquestion|run_in_background|codex|copilot|windsurf|agent-transcripts)\b|\bgpt-?[0-9o]|\breasoning (level|effort|budget)|\btask tool\b|/loop\b|\bagents window\b|\bcustom mode\b'
T3='\bt3\b|\bt3_|\b(schedule_task|delegate_task|list_scheduled_tasks|run_scheduled_task_now|delete_scheduled_task)\b'

status=0
for dir in "$SKILLS"/*/; do
  name="$(basename "$dir")"
  [[ "$MIRRORED" == *" $name "* ]] && continue
  pattern="$BANNED"
  [[ "$T3_ALLOWED" == *" $name "* ]] || pattern="$BANNED|$T3"
  while IFS= read -r -d '' file; do
    if ! PATTERN="$pattern" perl -ne '
        s{~/\.claude/voice\.md}{}g;
        if (/$ENV{PATTERN}/i) { print "$ARGV:$.: $_"; $bad = 1 }
        close ARGV if eof;
        END { exit($bad ? 1 : 0) }' "$file"; then
      status=1
    fi
  done < <(find "$dir" -type f -print0)
done

if [ "$status" -ne 0 ]; then
  echo "check-agnostic: banned words found" >&2
  exit 1
fi
echo "check-agnostic: clean"
