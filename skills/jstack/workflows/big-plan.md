# Big plan

For large, cross-cutting or unattended work, a multi-PR change, or anything no other workflow fits. Two modes: write the plan only, or design the run and execute it.

## Frame

1. If the change is one or two files with an obvious approach, skip the plan. Say so and use the fitting workflow.
2. State done as a falsifiable predicate, the scope in rough units with the blockers you found, and the rigor level. One-way doors and wide blast radius get more gates and artifacts.
3. Settle open questions by prototype (`prototype.md`). Ask the user only about product or preference calls no run can settle.

## Design

- Split into small units that land on their own. Riskiest unknown first. Scaffold and checks before features.
- Build the check before the work, with a baseline from before the change, so each result reads "old value, new value".
- One-way design decisions get `design-first` or `bakeoff`. Mechanical work with a settled shape does not.
- Fan out only across real seams, each worker in its own worktree (`separate-shared-state`). Script what a script can do before you fan out (`build-the-tool`).
- Design rewrites and migrations toward the target, and say where breakage in the middle is allowed (`aim-at-the-end-state`).
- Send bulk reading to subagents and cap the files in each phase (`guard-the-context`).

## Plan-only mode

Write the plan file. Open with what changes, the PRs in landing order, and the dependency graph: which branch from trunk, which wait for which, which files each may touch. One section per PR with checkboxes for dependencies, files, the one change, the visible result, and verification. A PR is verified only when its unit, live and perf boxes are checked. Each live box names a real scenario and a pass condition. Each perf box names the metric, the trunk baseline and the failing number. A PR that changes an interaction waits for the user's review.

Hand back the plan path and stop. Execution starts on the user's go.

## Run mode

Add the designed steps to your checklist. Each step is an experiment: state the hypothesis, make the smallest change, check against the predicate on the real artifact, keep or revert. Pair delegated work with a reviewer. If a worker games a check, reset and tighten the brief. If the check itself is wrong, fix it in its own change. Log each step with `decision-log` as it lands. At the end, check the whole against the predicate on the real product and turn any repeated correction into a check (`learn`).

**Reply:** the plan path or the run's result, the rigor level and why, the log path, what is verified, what is open.
