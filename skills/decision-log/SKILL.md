---
name: decision-log
description: Keep a reviewable decision trail for long or unattended work, one TSV row per decision with what, why, evidence and result, audited against the transcript before handback. Use for autonomous runs, multi-phase work, hillclimbs, or anything a person reviews after stepping away.
user-invocable: false
---

# Decision log

One TSV file, one row per decision. Columns: `ts`, `phase`, `decision`, `why`, `evidence`, `result`. Cells stay on one line. Evidence is a pointer (a commit, PR, `file:line`, artifact path), never a paragraph. Result is the outcome: `tests green`, `reverted`, `pixel-diff 0`, `INCONCLUSIVE`, `open`.

Append rows with `scripts/log.sh <logfile> <phase> <decision> <why> <evidence> <result>`. It stamps the time, writes the header on first use, flattens tabs and newlines, and defuses cells a spreadsheet would read as formulas.

Write each row the way you'd tell a teammate, in plain words. Log forks chosen, units finished with their check result, pivots and reverts with their trigger, blockers and fixed gates. One row per iteration in a loop. Skip the trivial.

```
ts	phase	decision	why	evidence	result
2026-05-24T09:40:00Z	harness	took screenshots of the old version first	to compare old and new	scripts/snapshot.sh	saved 120 screenshots
2026-05-24T12:30:00Z	widget	threw out a helper's work, its screenshots were blank	checked the files, not its summary	worktree reset	reverted, tightened the brief
```

## Rules

- Append only. A wrong call gets a new row that supersedes it.
- A new run adding to an existing log starts with a `start` row that names the time range of rows it didn't write. Use `start` for nothing else.
- Keep the log at `decisions.tsv` in the work folder, or `.audit/<task>.tsv` when several efforts run at once, out of git. Commit it only when a reviewer needs the trail to trust the result.

## Before handback

1. Audit your own rows against this run's transcript. Every row maps to a real decision and its evidence resolves. An unlogged fork or pivot is a gap, so add it. Correct with new rows, never edits.
2. Have a subagent on a different model, when the user's rules allow, read the log and the transcript and flag weak evidence, skipped or unproven checks, risky choices, and gaps a skim would miss. Without subagents, do this pass yourself and say so.
3. End the reply with an **Attention** section listing each flag with its row, or "no flags".

Render it in a terminal with `column -s$'\t' -t decisions.tsv`.
