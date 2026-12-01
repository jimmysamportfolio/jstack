---
name: fanout
description: Start N parallel workers, collect them all, and return one report. Use for parallel coverage over slices (packages, files, PRs), races between workers, audits, and independent verification.
user-invocable: false
---

# Fanout

1. **Frame.** State the done condition and the report you'll return. Choose the shape: split into slices, race N workers on one brief, or both. For a race, declare the rule up front: first pass, rank all, or best of.
2. **Brief.** Every brief stands alone: goal, scope, the exact slice or race arm, how to verify, and what to report. A worker that writes gets its own output path or worktree. A worker that checks commits gets the exact SHAs. A measuring worker gets the method: sample count and order.
3. **Start** all workers at once. Reports use `PASS`, `ISSUES` or `BLOCKED` with evidence. A worker that finds a defect lists every one it can prove, not only the first. Without subagents, run the slices yourself in sequence with the same briefs.
4. **Collect.** Drop a result that doesn't record the SHAs and method its brief asked for, and restart that worker once. A second miss is a gap. A gap is not a pass. Every slice needs a result.
5. **Report** once: a result table, one line per issue, gaps and dropouts, and the race rule if used. Don't paste raw worker output.
