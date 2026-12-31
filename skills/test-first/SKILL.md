---
name: test-first
description: Fix a bug by writing the failing test first, then the fix. Use when the bug has an obvious cheap local test path, or the user asks for a failing or regression test. Skip when the test would be expensive, integration-heavy or unclear.
user-invocable: false
---

# Test first

1. Name the intended behavior, the current behavior, and the smallest observable repro.
2. Pick the narrowest check already used for that code path: unit, component, integration or regression test. If none is practical, don't build a harness from scratch. Use the closest executable check instead: a script, a repro command, browser automation, a log assertion.
3. Write the smallest test that would have caught the bug. It encodes intended behavior, not the current implementation (jstack's `test-behavior`).
4. Run it before fixing. Confirm it fails for the right reason. Run it where no reviewer sees it: locally, or on a branch with no open PR. Review bots review every head of an open PR, so a pushed test-only commit gets one finding per failing test. Push the test and the fix together, test commit first.
5. Make the smallest fix that satisfies the intended behavior.
6. Rerun it and confirm it passes.

No new test beats a bad test: one that mostly tests mocks, encodes implementation details, depends on timing or global state, or would be deleted right after. Never change a test to match a wrong implementation, and never weaken an assertion without a clear reason.

**Report:** the failing-before output, the passing-after run, and any nearby checks. If you couldn't show a failing test, say why and what you used instead.
