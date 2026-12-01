# Data shape first

Apply before writing logic.

- Get the data shape right first. Define the core types early, trace every access pattern, and pick structures that fit the common paths. Remove duplication in the structure, not in every line.
- Before sharing state between actors, ask what happens if another actor changes it at the same time. If the answer is not "nothing", isolate it.
- Scaffold first. What helps every later phase (CI, tests, shared types) goes first, after dead code is gone. Keep commits small and single-purpose.
