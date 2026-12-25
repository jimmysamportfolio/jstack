# Autopilot

You own the finish line. Define done, then drive to it without stopping.

## One task

1. Write the finish line as a checkable predicate before the first step: tests green, repro fixed, all N PRs merged, pixel diff zero.
2. Arrange a wake-up for every way the wait can end. An event to watch (CI, a merge) gets a watcher that wakes you on the event, plus a long timer as a fallback. No event gets a timer sized to when the result is worth checking.
3. Each step makes the smallest change the evidence justifies, checks it against the predicate, commits if it moved, discards it if not. Make each step safe to run again after a crash (`idempotent-operations`).
4. Problems you find on the way that block the goal are yours: broken skills, flaky checks, tooling failures. Fix them, in their own PR when they are out of scope. Make any choice you can undo and say what you chose (`dont-block-on-the-human`). Surface only irreversible actions, product calls no experiment can settle, or a real dead end.
5. Log each step per `references/decision-log.md`.
6. Stop when the predicate holds. A plateau is not a stop. Change approach. Never relax the predicate to declare victory.

## A queue of PRs

The user names the queue and whether you may merge. Without explicit merge permission, stop each PR at verified and green.

1. Start one owner per PR, in parallel off trunk, never stacked unless a PR truly builds on another. Each owner builds, opens its PR with `ship`, proves the change on the real app, drives it to green, and keeps a decision log where a replacement can find it. Owners push each finished unit before starting the next.
2. Verify with agents that did not write the code. Run `delegate`'s fanout once at the code-ready head: rerun the checks, drive the change live, audit the diff. A rebase or small fix gets one verifier at the new head. A wording change gets none.
3. Block a PR only for a problem you can show at its head. A problem its base already has does not block.
4. Anything that loosens a gate (a raised budget, an allowlist entry, a disabled check) needs a verifier's proof and your own sign-off. Never bypass a required approval.
5. With merge permission, merge only verified heads tested on the trunk they land on, bottom-up, per `ship`.
6. Check on every owner on a long timer. An owner is stuck when it errors or shows no new pushes or log rows past its expected time. Replace a stuck owner at once.
7. On the user's stop, every owner stops writing and reports where it stands.

**Reply:** the predicate and its state, steps run, what landed, what was discarded. For a queue, each PR's state and verdict, what merged, and open user calls, through `catchup`.

## Principles for this work

<!-- principles: idempotent-operations separate-shared-state attack-the-premise -->
- `idempotent-operations`: For a command, job, retry or loop, ask what happens if it runs twice, or if the last run crashed at any point. Read the current state and apply only the difference. Write to a temp path and rename. Make a leftover lock or claim recognizably stale.
- `separate-shared-state`: When two actors could write the same file, branch, key or object, give each its own and merge where it is read. When one target is truly required, enforce it in code: a single writer, a lock, or compare-and-swap. Instructions are not a lock.
- `attack-the-premise`: When two fixes built on the same idea fail the same check, stop fixing. Write down the one sentence both assumed, and run something that would come out differently if it were false. Look at what the failures have in common. If one part always lands on the losing side, change what puts it there instead of adding a cleanup step.
<!-- /principles -->
