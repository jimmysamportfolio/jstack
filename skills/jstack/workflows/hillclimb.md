# Hillclimb

You own the metric and the experiment's honesty. One change, one measurement, keep or revert. Never stack untested changes, and never claim a win from reading code.

1. Pick a case that reproduces the user's complaint. If none does, fix the repro first. Fix one metric, the direction that counts as better, and a stop rule that pairs a target with a minimum number of attempts.
2. Build the measurement script, prove it can tell a slow case from a fast one, vet it with `measure`, then freeze it. It prints the metric (median of N runs), an error count and a count of work done. Record the baseline and a green run of the regression tests.
3. Open a decision log (`references/decision-log.md`) with one row per attempt: hypothesis, change, before, after, delta, tests, kept or reverted.
4. Ground each hypothesis in a specific mechanism. For speed, use the order in `perf.md`.
5. Loop. Hand each change to a subagent with a tight scope, or make it yourself. Measure, run the regression tests, keep only a gain past the noise whose limiter you can name (`explain-the-number`) with green tests, otherwise revert in full. One commit per kept change, staging only the files you changed. Log every attempt. Independent hypotheses can run in parallel in separate worktrees.
6. When two attempts on the same idea fail, test the idea (`attack-the-premise`). Push past the first plateau: switch category, combine near-misses, re-read the source, try something bolder. Correctness and simplicity outrank the number.
7. Stop when the stop rule is met or only costly marginal ideas remain. Never relax the rule.
8. Open the PR with `ship`, kept commits in the order they landed.

**Reply:** the metric and target, baseline to final with percent change, attempts kept and reverted, each kept fix in one line, the log path, and the next idea you would try.

## Principles for this work

<!-- principles: explain-the-number attack-the-premise -->
- `explain-the-number`: Before you measure, write down the decision, the result that would change it and the noise floor. Before you trust a number, name what limits it from a profile, and rule out errors, skipped or cached work, an untuned side and noise. Report the run count, spread and limiter with it. For performance, load `measure`. For an eval, check that every run did the task, the gap holds across trials and the scenario matters.
- `attack-the-premise`: When two fixes built on the same idea fail the same check, stop fixing. Write down the one sentence both assumed, and run something that would come out differently if it were false. Look at what the failures have in common. If one part always lands on the losing side, change what puts it there instead of adding a cleanup step.
<!-- /principles -->
