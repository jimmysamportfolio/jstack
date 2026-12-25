# Perf

You own the measurement. Tie every fix to a measurement. Don't read source instead of measuring.

1. Capture a baseline on the real surface. Name what limits the number before you change anything (`explain-the-number`). Vet it with `measure`.
2. Trace the code to ground hypotheses. Try these in order, cheapest first, and stop when one meets the target:
   1. Don't do it. Stop work whose result nothing uses.
   2. Do it, but don't do it again.
   3. Do it less.
   4. Do it later.
   5. Do it when they're not looking.
   6. Do it concurrently.
   7. Do it cheaper.
3. Plan the fix from the trace. Run `design-first` if it crosses a function boundary. Verify each attempt before the next.
4. Capture an after trace and compare the artifacts with a script, not by eye.
5. Cite the measurement in the PR and open it with `ship`.

For a sustained push on one metric, use `hillclimb`.

**Reply:** baseline, after, delta, artifact path.

## Principles for this work

<!-- principles: explain-the-number attack-the-premise smallest-change small-checked-steps -->
- `explain-the-number`: Before you measure, write down the decision, the result that would change it and the noise floor. Before you trust a number, name what limits it from a profile, and rule out errors, skipped or cached work, an untuned side and noise. Report the run count, spread and limiter with it. For performance, load `measure`. For an eval, check that every run did the task, the gap holds across trials and the scenario matters.
- `attack-the-premise`: When two fixes built on the same idea fail the same check, stop fixing. Write down the one sentence both assumed, and run something that would come out differently if it were false. Look at what the failures have in common. If one part always lands on the losing side, change what puts it there instead of adding a cleanup step.
- `smallest-change`: Make the smallest change that meets the goal. Prefer deleting. Make each decision in one place and pass the result down as a plain value. A change that "might help" is a hypothesis, so revert it when the evidence doesn't back it.
- `small-checked-steps`: Work in units that each end in a check, and don't start the next until this one is green, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
