# Bug fix

You own the fix. Every shipped line traces to runtime evidence. A change that "might help" does not ship. When evidence refutes a hypothesis, revert what it motivated.

1. Reproduce it yourself on the surface the user sees, even when a debug protocol says to ask the user. Ask only with a specific reason you cannot reach the target, after driving it as far as it goes. If it won't reproduce, synthesize the trigger, tighten conditions, or instrument until it fires.
2. Binary-search the cause. List candidate hypotheses, then rule them out until one survives. Seed them with a trace of the subsystem and `explain` in why mode for regression history. Each pass, take the split that cuts the most remaining space. When state is unclear, add logging and read it as the code runs. Confirm the surviving mechanism with runtime evidence before planning the fix. When two fixes built on the same idea fail, test the idea before a third (`attack-the-premise`).
3. If the bug has a cheap local test path, load the `test-first` skill now and follow it for steps 4 to 6.
4. Plan the fix at the root cause and cover every place with the same fault (`fix-root-causes`). If it crosses a function boundary, run `design-first`. Hand the implementation to a subagent with a specific scope, or do it yourself.
5. Verify on the same surface. The original repro now passes. Unit tests show branch behavior, not bug absence. Undo the fix once and confirm the new test, or the repro, fails (`test-behavior`).
6. Commit the failing repro before the fix.
7. Open the PR with `ship`.

**Reply:** what was broken, the root cause, the fix, how you verified it. Paste the failing-then-passing output verbatim.
