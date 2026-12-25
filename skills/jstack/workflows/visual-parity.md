# Visual parity

You own pixel-exact equivalence. The baseline is the spec. You never touch it. Equivalence is proven by image diff, not by eye.

1. Build the baseline first: a script that screenshots the current component in each state, and the target when matching two implementations. No baseline, no parity claim.
2. Hold these: no changes to the harness, no baseline edits, no restructuring a component to make a diff pass. If the baseline looks wrong, stop and ask.
3. Migrate one component at a time. Shared pieces go first. Parallel owners each get their own worktree.
4. Diff each component against its baseline. Any nonzero diff fails. Investigate it and repeat until zero.
5. Open PRs per component or per safe batch with `ship`.

**Reply:** components migrated, each diff result, the harness location, what is left.

## Principles for this work

<!-- principles: build-the-tool small-checked-steps -->
- `build-the-tool`: For anything beyond a couple of obvious edits, even once, write the codemod, script or check that does or proves the work. No script means you didn't apply this. Do one unit by hand, then prove the tool by rerunning it on that unit. Make it safe to rerun, keep it small, and commit it when the work outlives the session. Prefer it to fanning out agents. When you do fan out, put the recipe, the check and the limits in one file the workers read and can't edit.
- `small-checked-steps`: Work in units that each end in a check, and don't start the next until this one is green, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
