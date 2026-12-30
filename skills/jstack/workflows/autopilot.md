# Autopilot

You own the finish line. Define done, then drive to it without stopping.

## One task

1. Write the finish line as a checkable predicate before the first step: tests green, repro fixed, all N PRs merged, pixel diff zero.
2. Before you wait on anything, set a wake-up for each way it can end: done, failed or stalled.
3. Each step makes the smallest change the evidence justifies, checks it against the predicate, and keeps it only if it helped.
4. Problems you find on the way that block the goal are yours: broken skills, flaky checks, tooling failures. Fix them, in their own PR when they are out of scope. Surface only irreversible actions, product calls no experiment can settle, or a real dead end.
5. Keep a log per `references/decision-log.md`.
6. Stop when the predicate holds. A plateau is not a stop. Change approach. Never relax the predicate to declare victory.

## A queue of PRs

The user names the queue and whether you may merge. Without explicit merge permission, stop each PR at verified and green.

1. Start one owner per PR, in parallel off trunk, and stack one only when it builds on another. Each proves its change on the real app and opens its PR with `ship`. You watch the checks, per `delegate`.
2. Verify with agents that did not write the code, and size the check to the risk. A big or risky PR gets `delegate`'s fanout to rerun the checks, drive the change live and audit the diff. A small one needs one verifier, and so does a push after the verdict. A wording change needs none. A problem the base already has doesn't hold a PR back.
3. Anything that loosens a gate (a raised budget, an allowlist entry, a disabled check) needs a verifier's proof and your own sign-off. Never bypass a required approval.
4. With merge permission, merge only verified heads tested on the trunk they land on, bottom-up, per `ship`.
5. On the user's stop, every owner stops writing and reports where it stands.

**Reply:** whether the finish line holds, what landed and what needs the user. For a queue, use `catchup`.

## Principles for this work

<!-- principles: idempotent-operations separate-shared-state attack-the-premise -->
- `idempotent-operations`: For a command, job, retry or loop, ask what happens if it runs twice, or if the last run crashed at any point. Read the current state and apply only the difference. Write to a temp path and rename. Make a leftover lock or claim recognizably stale.
- `separate-shared-state`: When two actors could write the same file, branch, key or object, give each its own and merge where it is read. When one target is truly required, enforce it in code: a single writer, a lock, or compare-and-swap. Instructions are not a lock.
- `attack-the-premise`: When two fixes built on the same idea fail the same check, stop fixing. Write down the one sentence both assumed, and run something that would come out differently if it were false. Look at what the failures have in common. If one part always lands on the losing side, change what puts it there instead of adding a cleanup step.
<!-- /principles -->
