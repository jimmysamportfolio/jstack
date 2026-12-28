# Fanout

1. **Frame.** State the done condition and the report you'll return. Choose the shape: split into slices, race N workers on one brief, or both. For a race, declare the rule up front: first pass, rank all, or best of.
2. **Brief.** Every brief stands alone: goal, scope, the exact slice or race arm, how to verify, and what to report. A worker that writes gets its own output path or worktree. A worker that checks commits gets the exact SHAs. A measuring worker gets the method: sample count and order. A researching worker gets its share of any search limit the workers split, and marks each claim as read in full, skimmed or taken from a tool's summary, with who measured it and on what.
3. **Start** all workers at once. Reports use `PASS`, `ISSUES` or `BLOCKED` with evidence. A worker that finds a defect lists every one it can prove, not only the first. Without subagents, run the slices yourself in sequence with the same briefs.
4. **Collect.** Drop a result that doesn't record the SHAs and method its brief asked for, and restart that worker once. A second miss is a gap. A gap is not a pass. Every slice needs a result. Open the source yourself before a researcher's claim decides anything.
5. **Report** once: a result table, one line per issue, gaps and dropouts, and the race rule if used. Don't paste raw worker output.
