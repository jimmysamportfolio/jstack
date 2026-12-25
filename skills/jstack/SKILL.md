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
4. At each step, apply the matching lines under Principles below. Workflow steps name the ones that matter most there.

## Rules that always hold

- A change anyone can see on screen ships with before and after screenshots of the same state, side by side, in the PR itself, from the real app. That holds for small tweaks too.
- Report only findings you verified by a run. Mark anything else as a guess.
- A fork you could settle by running something gets a prototype (`workflows/prototype.md`), not a question.

## Principles

These are rules to apply, not skills to load. Before each kind of work below, read its group and do what the matching lines say.

**Before you write code**

- `data-shape-first`: Name the data shape before the logic. Define the core types, list every way the data gets read and written, and pick the structure that fits the common path. Do shared groundwork (types, tests, CI) first, right after dead code goes.
- `smallest-change`: Make the smallest change that meets the goal. Prefer deleting. Make each decision in one place and pass the result down as a plain value. A change that "might help" is a hypothesis, so revert it when the evidence doesn't back it.
- `subtract-before-you-add`: Remove dead weight first, then build on the simpler base, behind the same or a smaller public surface. Add no check, option or parser for a case nobody has seen. Delete an emptied file instead of leaving a stub. Cut redundant instructions from prompts too.
- `redesign-from-scratch`: When a new requirement would need a workaround, a special case or a second owner for the same state, don't bolt it on. Read every affected file, ask what you would build if the requirement had been there from day one, then get there in small steps. Carry it through types, docs and examples.
- `model-the-domain`: When you are about to add one more branch to an if/else chain, a second boolean that must match the first, or a shape check that other files repeat, stop. Use a state machine, a discriminated union, a lookup map, a reducer or an index instead. Leave code alone when it is clear, local and unlikely to grow, and drop any abstraction that removes no branch and no invalid state.
- `try-several-designs`: When the codebase has no precedent, or the choice depends on feel, build two or three throwaways and compare them side by side before you commit. Use `workflows/prototype.md`, or `bakeoff` for code.
- `experience-first`: When the easy build and the user's experience conflict, pick the experience. The user is whoever consumes the work, including the next engineer. Every feature and control must earn its place. Get alignment, spacing, transitions, feedback and error states right.
- `aim-at-the-end-state`: In a planned rewrite or migration, build toward the target. Don't write compatibility code to keep each middle step smooth. Planned, scoped, reversible breakage in the middle is fine. Say where it is allowed, keep strong checks on what you touch, and run the full checks at the end.
- `migrate-then-delete`: When a new internal API replaces an old one, move every caller and delete the old one in the same wave. Point the tests at the new contract and delete tests that only protect the old code. Skip this when an outside user depends on the old API or the project can't take a coordinated breaking change.
- `build-the-tool`: For anything beyond a couple of obvious edits, even once, write the codemod, script or check that does or proves the work. No script means you didn't apply this. Do one unit by hand, then prove the tool by rerunning it on that unit. Make it safe to rerun, keep it small, and commit it when the work outlives the session. Prefer it to fanning out agents. When you do fan out, put the recipe, the check and the limits in one file the workers read and can't edit.

**While you write code**

- `guard-the-boundaries`: Validate, narrow types and handle errors only where data crosses a system boundary, in or out: CLI args, config, external APIs, the network, the database. Inside, trust the types and add no second null check. Keep business logic in pure functions behind a thin shell, and keep transport and framework types out of the public API.
- `type-discipline`: Make the compiler reject bad states and unhandled variants. Give two same-typed arguments with different meanings their own types. Parse JSON, config, env vars and database rows into the typed model where they enter. Derive types from the schema that owns the shape.
- `idempotent-operations`: For a command, job, retry or loop, ask what happens if it runs twice, or if the last run crashed at any point. Read the current state and apply only the difference. Write to a temp path and rename. Make a leftover lock or claim recognizably stale.
- `separate-shared-state`: When two actors could write the same file, branch, key or object, give each its own and merge where it is read. When one target is truly required, enforce it in code: a single writer, a lock, or compare-and-swap. Instructions are not a lock.
- `minimize-reader-load`: A new reader must find where X comes from and what can change it in 30 seconds. Inline wrappers with one caller and layers that only forward. Prefer return values to mutation and locals to shared state. Derive a value instead of keeping two copies in sync. State an invariant once, at the boundary.

**When something is broken**

- `fix-root-causes`: Reproduce it, then ask why until the answer is a wrong decision in the code. Fix it there, not where it surfaced. Ask whether the state that triggered it is legitimate, such as a valid empty list. If it is, handle it where the code broke. If it should never exist, find what made it: a guard, retry, clamp or swallowed error there hides the bug. Fix every place with the same fault. If finding it took a deep dig, propose the cheap signal that would have shown it.
- `attack-the-premise`: When two fixes built on the same idea fail the same check, stop fixing. Write down the one sentence both assumed, and run something that would come out differently if it were false. Look at what the failures have in common. If one part always lands on the losing side, change what puts it there instead of adding a cleanup step.

**When you test, measure or call something done**

- `test-behavior`: Test what a user of the code can observe: return values, errors, stored state, outside effects. Try two edits on every test you write, change or keep. Break the behavior, and it must fail. Change only the internals, and it must still pass. Take the expected value from the requirement, not from the code. Pair "this never happens" with a case where it does. Assert the error type, not the message.
- `explain-the-number`: Before you measure, write down the decision, the result that would change it and the noise floor. Before you trust a number, name what limits it from a profile, and rule out errors, skipped or cached work, an untuned side and noise. Report the run count, spread and limiter with it. For performance, load `measure`. For an eval, check that every run did the task, the gap holds across trials and the scenario matters.
- `prove-it-works`: Run the real command or flow and read the real value. "It compiles", a timestamp, cached output and a self-report are not proof. Script the check when you can, and keep its output where the user can see it. When a check fails, suspect how you looked before you suspect the system. The verdict is verified, not verified or inconclusive. An inconclusive check, or one on the wrong surface, is not a pass.

**While you run the task**

- `small-checked-steps`: Work in units that each end in a check, and don't start the next until this one is green, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
- `guard-the-context`: Send bulk reading to subagents and keep their summaries. Save large output to a file and read slices. Cap the files in each phase.
- `dont-block-on-the-human`: About to ask "should I do X?" when X can be undone? Do it, then say what you did and why. Log a problem you notice and fix it in the next round. Ask about product direction and anything irreversible.
- `enforce-lessons`: Writing the same instruction a second time? Replace it with something that fails when broken: a type, a lint, a runtime check or a script. If it needs judgment, make it prominent and add an example of the failure. `learn` runs this end to end.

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
| "How does X work", "why is X like this" | `explain` |
| Review a change, "what could this break", or prove a state machine, race, retry or invariant can't go wrong | `stress-test` |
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

## Help

When the user asks which jstack skill fits, answer from the routing table and the workflow index, with one example prompt. Don't start the work.
