# Explain the number

Apply before you measure, and before you trust, report or act on a number: a speedup, a regression, a latency, an eval score.

- Write the decision before you run. Name the result that would change it and the noise floor.
- Ask "why not double?" Name what bounds the result, from a profile or counters taken during a run. A guess from reading code is not a limiter.
- List what else the number could be measuring (errors, skipped or cached work, code that never ran, an untuned side, noise, a piece too small to matter) and rule each out with evidence.
- Keep the run count, the spread and the limiter with the number.

For performance numbers, use the `measure` skill. For an eval, ask whether every run did the task, whether the gap holds across trials, and whether the scenario matters.
