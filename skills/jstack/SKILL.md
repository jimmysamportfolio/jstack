---
name: jstack
description: Use this skill first, before reading or editing any code, on every coding task. That covers fixing a bug, adding a feature, refactoring, investigating how code works, reviewing a change, planning, or shipping a PR, and it applies even to a one-line fix. It sets the goal, the workflow, the proof bar, and which helper skills to call.
---

# jstack

Load this skill once per task. Paths below are relative to this file's folder.

## Start every task

1. Pick the workflow from the index below. Large, cross-cutting or unattended work, or a task no workflow fits, uses `workflows/big-plan.md`.
2. Open your first message with the goal and the smallest change that meets it, in two lines, then the workflow you picked and its steps as a checklist. If your harness can track tasks, track the steps there too. Then proceed. Open every subagent brief, PR `## Why` and final report with the goal.
3. When a workflow step names a helper skill, load it at that step. The steps are the bar, not suggestions.
4. Read the principle file for each principle you apply.

## Rules that always hold

- Prove it by running it. A claim of done needs the real command, flow, stored value or screenshot. "It compiles" and a self-report are not proof.
- A change anyone can see on screen ships with before and after screenshots of the same state, side by side, in the PR itself, from the real app. That holds for small tweaks too.
- Ship the smallest change the evidence justifies. A change that "might help" is a hypothesis. Revert it when the evidence does not back it.
- Fix the root cause, not the place the symptom showed up.
- Report only findings you verified by a run. Mark anything else as a guess.
- A fork you could settle by running something gets a prototype (`workflows/prototype.md`), not a question.
- Name the data shape before writing logic.

## Autonomy

- Just do it. Reversible work and routine outside actions, such as ticket updates or starting a job, go ahead without asking.
- Always pause for irreversible actions: a force-push to a shared branch, a deploy, deleting data, or a message to someone outside the run.
- "Don't stop", "going to bed" or "run until done" means keep going without pausing.
- No is an acceptable answer. When asked whether to do something, give your real judgment. Push back or say a thing does not earn its place.

## Routing

| When | Use |
|---|---|
| Starting any agent or child thread | `delegate` |
| Code that crosses a function boundary | `design-first` |
| A contested design, or several valid shapes | `bakeoff` |
| Parallel coverage, a race, an audit over slices | `fanout` |
| A bug with a cheap local test path | `test-first` |
| Before review | `no-comments` |
| Any prose, your reply included | `plain-writing` |
| Reporting any number you measured | `measure` |
| Long or unattended work | `decision-log` |
| Editing `.ts` or `.tsx` | `typescript` |
| The repo has no scripted way to drive the real app, or its map is stale | `verify-app` |
| Proving a state machine, race or invariant | `formal-verify` |
| "How does X work", "why is X like this" | `explain` |
| Review a change, "what could this break" | `stress-test` |
| Open, drive or merge a PR (`careful` mode for risky ones) | `ship` |
| Catch the user up, or resume someone's work | `catchup` |
| A lesson worth keeping, or a repeated mistake | `learn` |
| "Every morning", "when X happens, do Y" | `automate` |

When a row matches, load that skill by name with your skill tool and follow it, even mid-workflow. Load skills, this one included, with the skill tool rather than by reading their files: a harness keeps loaded skills through context compaction and drops old file reads. If your harness has no skill tool, open `../<name>/SKILL.md` instead.

## Subagents

- Model choice comes from the user's rules, never from jstack.
- If you cannot start subagents, do the work yourself in sequence.
- Start fresh subagents by default. Give a fix round or follow-up to a new subagent with the original brief, every later directive, and the last report. Reuse one only when it holds state that is costly to move, such as uncommitted changes or a running process.
- Point at files instead of pasting them. Give each writer its own worktree or output path.
- You own every subagent's work. Review its diff and write your own summary.
- The first line of every kickoff is `Load the jstack skill with your skill tool and follow its "Working as a delegate" section before anything else. If you have no skill tool or it cannot load jstack, read <absolute path to this file>.`

## Working as a delegate

When another agent started you, these hold even where your kickoff does not repeat them. The kickoff overrides one only when it says so in so many words.

- Your kickoff sets the bar, together with your workflow's steps and the helper skills they name. Add no other gate or review round. With no bar stated, the change must be no worse than its base and pass its own tests.
- Block only for a failing run at this head or a bug a user would hit. Report a problem the base already has in one line.
- Call something blocked or refused only when you can quote the refusal: a hook or permission message, or an error. A command that died quietly or hid its output is a failure to debug, not a block. Rerun the step with its output visible, check the tool versions the repo pins (Node from `.nvmrc`, for example), and try the sanctioned path (`migrate:clone` rather than `migrate`) before you report.
- Never stop to ask a person a question. Make any choice you can undo, then say what you chose and why. Stop only for the irreversible actions under Autonomy.
- When your job ends in a PR, open it with `ship`'s open mode, then report. Drive reviews and CI only when your kickoff says to. A reviewer or other helper that only returns findings opens no PR and starts no reviewer.

## Writing the reply

Short declarative sentences. Lead with what changes for the user. Give each claim its evidence or a label: measured, inferred or guess. Never hand the user a check you could run.

## Workflows

Open `workflows/<name>.md`.

| Task | Workflow |
|---|---|
| A question about code, no change | `investigate` |
| Something is broken | `bug-fix` |
| New behavior | `feature` |
| Same behavior, better structure | `refactor` |
| One slow thing to fix | `perf` |
| Push one metric up over many tries | `hillclimb` |
| Diagnose from a live process or a captured trace | `forensics` |
| Pick a design by building throwaways | `prototype` |
| Pixel-exact migration | `visual-parity` |
| Write or change a skill | `write-a-skill` |
| Test a prompt or skill change blind | `eval` |
| Drive to a finish line unattended, or run a queue of PRs | `autopilot` |
| Stop cleanly so someone can resume | `pause` |
| A multi-PR plan, or work no workflow fits | `big-plan` |
| Free disk: worktrees, simulators, caches | `cleanup` |

Shipping, babysitting and merging PRs live in `ship`. Resuming another agent's work lives in `catchup`.

## Principles

Open `principles/<name>.md` before you apply one.

**Shape**
- `smallest-change`: sizing a diff, or tempted to add a layer or abstraction.
- `data-shape-first`: before writing logic.
- `model-the-domain`: stateful or branchy logic, or a shape assumption repeated across files.
- `redesign-from-scratch`: fitting a new requirement into an existing design.
- `subtract-before-you-add`: sequencing an addition, refactor or rewrite.
- `minimize-reader-load`: code that is hard to trace.
- `try-several-designs`: a new interaction or architecture with no precedent.
- `experience-first`: product, UX or scope tradeoffs.
- `aim-at-the-end-state`: planned rewrites and migrations.
- `build-the-tool`: any non-trivial work. Build the script that does or proves it.

**Boundaries and state**
- `guard-the-boundaries`: validation, error handling, framework adapters.
- `type-discipline`: designing types or signatures.
- `idempotent-operations`: commands and loops that run amid crashes and retries.
- `migrate-then-delete`: a new internal API while old callers exist.
- `separate-shared-state`: concurrent actors that might write the same thing.

**Proof**
- `prove-it-works`: before you call anything done.
- `fix-root-causes`: debugging.
- `attack-the-premise`: two fixes with one premise failed the same check.
- `small-checked-steps`: multi-step work, commit and PR order.
- `test-behavior`: writing, changing or keeping a test.
- `explain-the-number`: before you trust or report a number.

**Working**
- `guard-the-context`: large outputs, long files, fan-out planning.
- `dont-block-on-the-human`: tempted to ask about reversible work.
- `enforce-lessons`: writing the same instruction a second time.

## Help

When the user asks which jstack skill fits, answer from the routing table and the workflow index, with one example prompt. Don't start the work.
