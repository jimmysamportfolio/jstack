# Visual parity

You own pixel-exact equivalence. The baseline is the spec. You never touch it. Equivalence is proven by image diff, not by eye.

1. Build the baseline first: a script that screenshots the current component in each state, and the target when matching two implementations. No baseline, no parity claim.
2. Hold these: no changes to the harness, no baseline edits, no restructuring a component to make a diff pass. If the baseline looks wrong, stop and ask.
3. Migrate one component at a time. Shared pieces go first. Parallel owners each get their own worktree.
4. Diff each component against its baseline. Any nonzero diff fails. Investigate it and repeat until zero.
5. Open PRs per component or per safe batch with `ship`.

**Reply:** components migrated, each diff result, the harness location, what is left.
