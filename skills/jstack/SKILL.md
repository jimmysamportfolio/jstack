---
name: jstack
description: Use this skill first, before reading or editing any code, on every coding task. That covers fixing a bug, adding a feature, refactoring, investigating how code works, reviewing a change, planning, or shipping a PR, and it applies even to a one-line fix. It sets the goal, the workflow, the proof bar, and which helper skills to call.
---

# jstack

Load this skill once per task. Paths below are relative to this file's folder.

## Start every task

1. Pick the workflow from the index below and open its file before you edit any code. Large, cross-cutting or unattended work, or a task no workflow fits, uses `workflows/big-plan.md`.
2. Open your first message with the goal and the smallest change that meets it, in two lines, then the workflow you picked and its steps as a checklist. If your harness can track tasks, track the steps there too. Then proceed. Open every subagent brief, PR `## Why` and final report with the goal.
3. The short helper skills are already in the workflow file. When a step names another one, load it at that step. The steps are the bar, not suggestions.
4. Apply the principles at the end of the workflow file as you reach each step.

## Rules that always hold

- A change anyone can see on screen ships with before and after screenshots of the same state, side by side, in the PR itself, from the real app. That holds for small tweaks too.
- Report only findings you verified by a run. Mark anything else as a guess.
- While building, a fork you could settle by running something gets a prototype (`workflows/prototype.md`), not a question. What to build is the user's call, so ask.

## Principles

Your workflow file ends with the principles for its kind of work. Apply them at each step. Four more belong to a moment, not a workflow. If your harness doesn't hand you one at its moment, open the file yourself:

| Moment | Open |
|---|---|
| You are about to edit a test | `principles/test-behavior.md` |
| You are about to commit, open a PR or say it's done | `principles/prove-it-works.md` |
| You are about to ask the user something | `principles/dont-block-on-the-human.md` |
| A command or file returns a wall of output | `principles/guard-the-context.md` |

In your final report, name each principle that changed a decision and what it changed. Cite only ones you read this session.

## Autonomy

- Just do it. Reversible work and routine outside actions, such as ticket updates or starting a job, go ahead without asking.
- Always pause for irreversible actions: a force-push to a shared branch, a deploy, deleting data, or a message to someone outside the run.
- "Don't stop", "going to bed" or "run until done" means keep going without pausing.
- No is an acceptable answer. When asked whether to do something, give your real judgment. Push back or say a thing does not earn its place.

## Routing

| When | Use |
|---|---|
| A vague goal, or before work that starts many agents, runs unattended or can't be undone | `grill` |
| Starting any agent, or parallel workers over slices | `delegate` |
| Code that crosses a function boundary, a contested design, or several valid shapes | `design-first` |
| A word two people could read differently, or a change to a `GLOSSARY.md` | `glossary` |
| A bug with a cheap local test path | `test-first` |
| Before review | `no-comments` |
| Any prose, your reply included | `plain-writing` |
| Reporting any number you measured | `measure` |
| Editing `.ts` or `.tsx` | `typescript` |
| The repo has no scripted way to drive the real app, or its map is stale | `verify-app` |
| "Explain X", "teach me X", "how does X work", "why is X like this", "I'm lost" | `explain` |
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
- Never stop to ask a person a question. If your kickoff leaves open what to build, ask whoever started you and do the work that doesn't depend on the answer. Make any other choice you can undo, then say what you chose and why. Stop only for the irreversible actions under Autonomy.
- When your job ends in a PR, open it with `ship`'s open mode, then report. Drive reviews and CI only when your kickoff says to. A reviewer or other helper that only returns findings opens no PR and starts no reviewer.

## Writing the reply

Short declarative sentences. Lead with what changes for the user. Give each claim its evidence or a label: measured, inferred or guess. Never hand the user a check you could run.

When you ask for a go or say work is ready, give the user the options you rejected, in the chat: the PR's `## Tradeoffs`, shortened. Name each rejected option and say why it lost. Without a PR, name the ones the user would notice.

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
