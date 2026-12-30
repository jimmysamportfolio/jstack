# Decision log

One TSV file, one row per decision. Columns: `ts`, `phase`, `decision`, `why`, `evidence`, `result`. Evidence is a pointer (a commit, PR, `file:line`, artifact path), never a paragraph. Result is the outcome: `tests green`, `reverted`, `pixel-diff 0`, `INCONCLUSIVE`, `open`.

Append rows with `../scripts/log.sh <logfile> <phase> <decision> <why> <evidence> <result>`.

Write each row the way you'd tell a teammate, in plain words. Log forks chosen, units finished with their check result, pivots and reverts with their trigger, blockers and fixed gates. One row per iteration in a loop. Skip the trivial.

```
ts	phase	decision	why	evidence	result
2026-05-24T09:40:00Z	harness	took screenshots of the old version first	to compare old and new	scripts/snapshot.sh	saved 120 screenshots
2026-05-24T12:30:00Z	widget	threw out a helper's work, its screenshots were blank	checked the files, not its summary	worktree reset	reverted, tightened the brief
```

## Rules

- Append only. A wrong call gets a new row that supersedes it.
- Keep the log where your brief says, or at `decisions.tsv` in the work folder, out of git. Commit it only when a reviewer needs the trail to trust the result.

## Before handback

Read your rows against what happened, check that each one's evidence still opens, and add a fork or pivot you didn't log. After a long unattended run, have a fresh subagent read the log against the transcript for weak evidence, skipped checks and risky choices. Tell the user what it flagged, with the row.

Render it in a terminal with `column -s$'\t' -t decisions.tsv`.
