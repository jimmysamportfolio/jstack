# Perf

You own the measurement. Tie every fix to a measurement. Don't read source instead of measuring.

1. Capture a baseline on the real surface. Name what limits the number before you change anything (`explain-the-number`). Vet it with the measuring steps below.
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

## Measuring steps

<!-- skill: measure -->
Answer each question with evidence from a run, not a guess about the code. For a quick ballpark the user asked for, one run is enough, but still check questions 4 and 7 and say it was one run. A choice between options is never a ballpark.

Before running: write the claim you expect to ship ("export is 30% faster at p50 on the 60k-row dataset"). Read the measurement script and note what it times and ignores. Check machine load (`uptime`) and core count. If the machine is busy and you can't stop the noise, alternate the sides and say so.

1. **Why not double?** Name the limiter from a profile taken in a run you don't report: CPU per process, a runtime profiler, I/O wait, syscall counts. Watch the load generator too. If a change didn't move the number, the limiter says why.
2. **Was it tuned?** Run every side as production runs it: release builds, production flags, pools, caches, the same versions and data. If one side runs on defaults, you compared configurations. Tune it and measure again before picking a winner.
3. **Did it break limits?** Compare bytes per second with disk and network bandwidth, and operations times cost with your cores. Removing a piece that takes 10% of the run makes it at most about 11% faster. A result past a limit measured a cache, a no-op or a bug.
4. **Did it error?** Count failures and check outputs are correct, not just present. Rejections are fast and timeouts are slow.
5. **Does it reproduce?** At least 5 runs per side, alternating A, B, A, B. Report the median and range. A gap smaller than run-to-run spread is no measurable difference.
6. **Does it matter?** Measure the end-to-end path a user waits on, with realistic data and concurrency, and report a micro result as a share of the whole.
7. **Did it even happen?** Confirm the work ran inside the timed region: the request arrived, the rows were written, the result was used. Lazy code and timeouts produce numbers for work that never ran.

**Report:** lead with the verdict: faster, slower, no measurable difference, or inconclusive. Give the number with its unit, the run count, the range and the limiter, such as "p50 41 ms to 33 ms, median of 7 runs per side, range 32 to 35 ms after, bound by JSON parsing on one core". Call it inconclusive when you can't name the limiter, a side ran untuned, or you couldn't check 4 and 7. Keep a PR body to one number and link the rest.
<!-- /skill -->

## Principles for this work

<!-- principles: explain-the-number attack-the-premise smallest-change small-checked-steps -->
- `explain-the-number`: Before you measure, write down the decision, the result that would change it and the noise floor. Before you trust a number, name what limits it from a profile, and rule out errors, skipped or cached work, an untuned side and noise. Report the run count, spread and limiter with it. For performance, load `measure`. For an eval, check that every run did the task, the gap holds across trials and the scenario matters.
- `attack-the-premise`: When two fixes built on the same idea fail the same check, stop fixing. Write down the one sentence both assumed, and run something that would come out differently if it were false. Look at what the failures have in common. If one part always lands on the losing side, change what puts it there instead of adding a cleanup step.
- `smallest-change`: Make the smallest change that meets the goal. Prefer deleting. Make each decision in one place and pass the result down as a plain value. A change that "might help" is a hypothesis, so revert it when the evidence doesn't back it.
- `small-checked-steps`: Work in units that each end in a check, and don't start the next until this one is green, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
