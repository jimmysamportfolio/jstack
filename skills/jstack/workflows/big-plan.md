# Big plan

For large, cross-cutting or unattended work, a multi-PR change, or anything no other workflow fits. Two modes: write the plan only, or design the run and execute it.

## Frame

1. If the change is one or two files with an obvious approach, skip the plan. Say so and use the fitting workflow.
2. State done as a falsifiable predicate, the scope in rough units with the blockers you found, and the rigor level. One-way doors and wide blast radius get more gates and artifacts.
3. Agree on the job with the user through `grill`, before you start any agent. Settle the questions a run can answer by prototype (`prototype.md`).

## Design

- Split into small units that land on their own, each about one readable PR (`ship`). Riskiest unknown first. Scaffold and checks before features.
- Build the check before the work, with a baseline from before the change, so each result reads "old value, new value".
- One-way design decisions get `design-first`, with its bakeoff when contested. Mechanical work with a settled shape does not.
- Fan out only across real seams, each worker in its own worktree (`separate-shared-state`). Script what a script can do before you fan out (`build-the-tool`).
- Design rewrites and migrations toward the target, and say where breakage in the middle is allowed (`aim-at-the-end-state`).
- Send bulk reading to subagents and cap the files in each phase (`guard-the-context`).

## Plan-only mode

Write the plan file. Open with what changes, the PRs in landing order, and the dependency graph: which branch from trunk, which wait for which, which files each may touch. One section per PR with checkboxes for dependencies, files, the one change, the visible result, and verification. A PR is verified only when its unit, live and perf boxes are checked. Each live box names a real scenario and a pass condition. Each perf box names the metric, the trunk baseline and the failing number. A PR that changes an interaction waits for the user's review.

Hand back the plan path and stop. Execution starts on the user's go.

## Run mode

Add the designed steps to your checklist. Each step is an experiment: state the hypothesis, make the smallest change, check against the predicate on the real artifact, keep or revert. Pair delegated work with a reviewer. If a worker games a check, reset and tighten the brief. If the check itself is wrong, fix it in its own change. Log each step per `references/decision-log.md` as it lands. At the end, check the whole against the predicate on the real product and turn any repeated correction into a check (`learn`).

**Reply:** the plan path or the run's result, the rigor level and why, the log path, what is verified, what is open.

## Principles for this work

<!-- principles: aim-at-the-end-state separate-shared-state idempotent-operations build-the-tool small-checked-steps -->
- `aim-at-the-end-state`: In a planned rewrite or migration, build toward the target. Don't write compatibility code to keep each middle step smooth. Planned, scoped, reversible breakage in the middle is fine. Say where it is allowed, keep strong checks on what you touch, and run the full checks at the end.
- `separate-shared-state`: When two actors could write the same file, branch, key or object, give each its own and merge where it is read. When one target is truly required, enforce it in code: a single writer, a lock, or compare-and-swap. Instructions are not a lock.
- `idempotent-operations`: For a command, job, retry or loop, ask what happens if it runs twice, or if the last run crashed at any point. Read the current state and apply only the difference. Write to a temp path and rename. Make a leftover lock or claim recognizably stale.
- `build-the-tool`: For anything beyond a couple of obvious edits, even once, write the codemod, script or check that does or proves the work. No script means you didn't apply this. Do one unit by hand, then prove the tool by rerunning it on that unit. Make it safe to rerun, keep it small, and commit it when the work outlives the session. Prefer it to fanning out agents. When you do fan out, put the recipe, the check and the limits in one file the workers read and can't edit.
- `small-checked-steps`: Work in units that each end in a check, and don't start the next until this one is green, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
