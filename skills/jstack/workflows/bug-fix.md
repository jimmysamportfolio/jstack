# Bug fix

You own the fix. Every shipped line traces to runtime evidence. A change that "might help" does not ship. When evidence refutes a hypothesis, revert what it motivated.

1. Reproduce it yourself on the surface the user sees, even when a debug protocol says to ask the user. Ask only with a specific reason you cannot reach the target, after driving it as far as it goes. If it won't reproduce, synthesize the trigger, tighten conditions, or instrument until it fires.
2. Binary-search the cause. List candidate hypotheses, then rule them out until one survives. Seed them with a trace of the subsystem and `explain` in why mode for regression history. Each pass, take the split that cuts the most remaining space. When state is unclear, add logging and read it as the code runs. Confirm the surviving mechanism with runtime evidence before planning the fix. When two fixes built on the same idea fail, test the idea before a third (`attack-the-premise`).
3. If the bug has a cheap local test path, follow the test steps below for steps 4 to 6.
4. Plan the fix at the root cause and cover every place with the same fault (`fix-root-causes`). If it crosses a function boundary, run `design-first`. Hand the implementation to a subagent with a specific scope, or do it yourself.
5. Verify on the same surface. The original repro now passes. Unit tests show branch behavior, not bug absence. Undo the fix once and confirm the new test, or the repro, fails (`test-behavior`).
6. Commit the failing repro before the fix.
7. Open the PR with `ship`.

**Reply:** what was broken, the root cause, the fix, how you verified it. Paste the failing-then-passing output verbatim.

## Test steps

<!-- skill: test-first -->
1. Name the intended behavior, the current behavior, and the smallest observable repro.
2. Pick the narrowest check already used for that code path: unit, component, integration or regression test. If none is practical, don't build a harness from scratch. Use the closest executable check instead: a script, a repro command, browser automation, a log assertion.
3. Write the smallest test that would have caught the bug. It encodes intended behavior, not the current implementation (jstack's `test-behavior`).
4. Run it before fixing. Confirm it fails for the right reason.
5. Make the smallest fix that satisfies the intended behavior.
6. Rerun it and confirm it passes. Commit the test before the fix.

No new test beats a bad test: one that mostly tests mocks, encodes implementation details, depends on timing or global state, or would be deleted right after. Never change a test to match a wrong implementation, and never weaken an assertion without a clear reason.

**Report:** the failing-before output, the passing-after run, and any nearby checks. If you couldn't show a failing test, say why and what you used instead.
<!-- /skill -->

## Principles for this work

<!-- principles: fix-root-causes attack-the-premise smallest-change small-checked-steps idempotent-operations -->
- `fix-root-causes`: Reproduce it, then ask why until the answer is a wrong decision in the code. Fix it there, not where it surfaced. Ask whether the state that triggered it is legitimate, such as a valid empty list. If it is, handle it where the code broke. If it should never exist, find what made it: a guard, retry, clamp or swallowed error there hides the bug. Fix every place with the same fault. If finding it took a deep dig, propose the cheap signal that would have shown it.
- `attack-the-premise`: When two fixes built on the same idea fail the same check, stop fixing. Write down the one sentence both assumed, and run something that would come out differently if it were false. Look at what the failures have in common. If one part always lands on the losing side, change what puts it there instead of adding a cleanup step.
- `smallest-change`: Make the smallest change that meets the goal. Prefer deleting. Make each decision in one place and pass the result down as a plain value. A change that "might help" is a hypothesis, so revert it when the evidence doesn't back it.
- `small-checked-steps`: Work in units that each end in a check, and don't start the next until this one is green, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
- `idempotent-operations`: For a command, job, retry or loop, ask what happens if it runs twice, or if the last run crashed at any point. Read the current state and apply only the difference. Write to a temp path and rename. Make a leftover lock or claim recognizably stale.
<!-- /principles -->
