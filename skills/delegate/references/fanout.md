# Fanout

1. **Frame.** State the done condition and the report you'll return. Choose the shape: split into slices, race N workers on one brief, or both. For a race, declare the rule up front: first pass, rank all, or best of.
2. **Brief.** Every brief stands alone: goal, scope, the exact slice or race arm, how to verify, and what to report. A worker that writes gets its own output path or worktree. A worker that checks commits gets the exact SHAs. A measuring worker gets the method: sample count and order. A researching worker gets its share of any search limit the workers split, and marks each claim as read in full, skimmed or taken from a tool's summary, with who measured it and on what.
3. **Start** all workers at once. Each report gives its evidence and lists every defect it can prove, not only the first.
4. **Collect.** A result without the SHAs or method its brief asked for doesn't count. Rerun it if the slice matters, or report a gap. A gap is not a pass. Every slice needs a result. Open the source yourself before a researcher's claim decides anything.
5. **Report** once, in your own words: what was found, what wasn't covered, and how a race was decided.
