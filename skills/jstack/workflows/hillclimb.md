# Hillclimb

You own the metric and the experiment's honesty. One change, one measurement, keep or revert. Never stack untested changes, and never claim a win from reading code.

1. Pick a case that reproduces the user's complaint. If none does, fix the repro first. Fix one metric, the direction that counts as better, and when you'll stop.
2. Build the measurement script, prove it can tell a slow case from a fast one, vet it with `measure`, then freeze it. It prints the metric (median of N runs), an error count and a count of work done. Record the baseline and a green run of the regression tests.
3. Log each attempt per `references/decision-log.md`: what you tried and why, the number before and after, and whether you kept it.
4. Ground each hypothesis in a specific mechanism. For speed, use the order in `perf.md`.
5. Loop. Make one change, measure, run the regression tests, keep only a gain past the noise with green tests, otherwise revert in full. Name what limits the number when you can (`explain-the-number`). One commit per kept change, staging only the files you changed. Independent hypotheses can run in parallel in separate worktrees.
6. Push past the first plateau: switch category, combine near-misses, re-read the source, try something bolder. Correctness and simplicity outrank the number.
7. Stop when the stop rule is met or only costly marginal ideas remain. Never relax the rule.
8. Open the PR with `ship`, kept commits in the order they landed.

**Reply:** the metric and target, baseline to final with percent change, attempts kept and reverted, each kept fix in one line, the log path, and the next idea you would try.

## Principles for this work

<!-- principles: explain-the-number attack-the-premise -->
- `explain-the-number`: Before you measure, know what result would change the decision and how big the noise is. Before you trust a number, name what limits it from a profile, and rule out errors, skipped or cached work, an untuned side and noise. Report the run count, spread and limiter with it. For an eval, check that every run did the task, the gap holds across trials and the scenario matters.
- `attack-the-premise`: When two fixes built on the same idea fail the same check, stop fixing. Write down the one sentence both assumed, and run something that would come out differently if it were false. Look at what the failures have in common. If one part always lands on the losing side, change what puts it there instead of adding a cleanup step.
<!-- /principles -->
