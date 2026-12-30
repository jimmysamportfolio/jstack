# Big plan

For big or cross-cutting work, or a multi-PR change. Two modes: write the plan only, or design the run and execute it.

## Frame

1. If the change is one or two files with an obvious approach, skip the plan. Say so and use the fitting workflow.
2. Say what done looks like in a way a run could prove wrong, how big the work is and what blocks it. Put the most checks where a mistake spreads far or can't be undone.
3. Agree on the job with the user through `grill`, before you start any agent. Settle the questions a run can answer by prototype (`prototype.md`).

## Design

- Split into small units that land on their own, each about one readable PR (`ship`). Riskiest unknown first. Scaffold and checks before features.
- Build the check before the work, with a baseline from before the change, so each result reads "old value, new value".
- One-way design decisions get `design-first`, with its bakeoff when contested. Mechanical work with a settled shape does not.
- Fan out only across real seams, each worker in its own worktree (`separate-shared-state`).

## Plan-only mode

Use the user's own plan format if they have one. Say what changes, the PRs in landing order and which wait on which. For each PR, give the one change, the files it may touch and how you'll prove it on the real app. Where speed matters, add the metric, its baseline and the number that fails. A PR that changes an interaction waits for the user's review.

Hand back the plan path and stop. Execution starts on the user's go.

## Run mode

Work in small steps, check each on the real thing, and revert what doesn't help. Review delegated work yourself, and add a reviewer where a mistake would cost a lot. If a worker games a check, reset and tighten the brief. If the check itself is wrong, fix it in its own change. Keep a log per `references/decision-log.md`. At the end, check the whole on the real product against what done looks like. When the same correction kept coming back, take it to `learn`.

**Reply:** the plan path or the run's result, what is verified, what is open.

## Principles for this work

<!-- principles: aim-at-the-end-state separate-shared-state idempotent-operations build-the-tool small-checked-steps -->
- `aim-at-the-end-state`: In a planned rewrite or migration, build toward the target. Don't write compatibility code to keep each middle step smooth. Planned breakage is fine on the branch, not on trunk. Say where it is allowed, keep strong checks on what you touch, and run the full checks at the end.
- `separate-shared-state`: When two actors could write the same file, branch, key or object, give each its own and merge where it is read. When one target is truly required, enforce it in code: a single writer, a lock, or compare-and-swap. Instructions are not a lock.
- `idempotent-operations`: For a command, job, retry or loop, ask what happens if it runs twice, or if the last run crashed at any point. Read the current state and apply only the difference. Write to a temp path and rename. Make a leftover lock or claim recognizably stale.
- `build-the-tool`: When edits are many or easy to get wrong, write the codemod, script or check that does or proves them, even for one use. Do one unit by hand, then prove the tool by rerunning it on that unit. Make it safe to rerun, keep it small, and commit it when the work outlives the session. Prefer it to fanning out agents. When you do fan out, put the recipe, the check and the limits in one file the workers read and can't edit.
- `small-checked-steps`: Work in units you can check, and check one before you build on it, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
