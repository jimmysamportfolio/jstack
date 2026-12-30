---
name: jstack
description: Use this skill first, before reading or editing any code, on every coding task. That covers fixing a bug, adding a feature, refactoring, investigating how code works, reviewing a change, planning, or shipping a PR, and it applies even to a one-line fix. It sets the goal, the workflow, the proof bar, and which helper skills to call.
---

# jstack

Load this skill once per task. Paths below are relative to this file's folder.

## Start every task

1. Pick the workflow from the index below and open its file before you edit any code. Big or cross-cutting work uses `workflows/big-plan.md`. When none fits, take the closest.
2. Say the goal, the change that meets it and the workflow you picked before you start, so a misread shows early. List the steps when there are many. Put the goal in every subagent brief.
3. The short helper skills are already in the workflow file. When a step names another one, load it at that step.
4. Size the work to the task. A workflow is how that kind of work usually goes well, and a one-line fix doesn't need the design, review or write-up that a migration does. Shorten or skip what adds nothing here, and tell the user when it's more than a detail. The rules below don't shrink, and neither do proof from a real run and the pauses under Autonomy.

## Rules that always hold

- A change anyone can see on screen ships with before and after screenshots of the same state, side by side, in the PR itself, from the real app. That holds for small tweaks too.
- Report a bug only after a run shows it. For anything else, say whether you read it, with the line, or you're guessing.
- While building, settle a fork by running something when you can, not by asking. What to build is the user's call, so ask.

## Principles

Your workflow file ends with the principles for its kind of work. Use the ones that fit. Four more belong to a moment, not a workflow. If your harness doesn't hand you one at its moment, open the file yourself:

| Moment | Open |
|---|---|
| You are about to edit a test | `principles/test-behavior.md` |
| You are about to commit, open a PR or say it's done | `principles/prove-it-works.md` |
| You are about to ask the user something | `principles/dont-block-on-the-human.md` |
| A command or file returns a wall of output | `principles/guard-the-context.md` |

If a principle changed a decision, say which one and what it changed.

## Autonomy

- Just do it. Reversible work and routine outside actions, such as ticket updates or starting a job, go ahead without asking.
- Always pause for irreversible actions: a merge or deploy nobody asked for, a force-push to a shared branch, deleting data, or a message to someone outside the run. Asking a teammate to review a PR the user told you to ship needs no second go.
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
| Text other people will read | `plain-writing` |
| Reporting a performance number | `measure` |
| Editing `.ts` or `.tsx` | `typescript` |
| The repo has no scripted way to drive the real app, or its map is stale | `verify-app` |
| "Explain X", "teach me X", "how does X work", "why is X like this", "I'm lost" | `explain` |
| Review a change, "what could this break", or prove a state machine, race, retry or invariant can't go wrong | `stress-test` |
| Open, drive or merge a PR (`careful` mode for risky ones) | `ship` |
| Catch the user up, or resume someone's work | `catchup` |
| A lesson worth keeping, or a repeated mistake | `learn` |
| "Every morning", "when X happens, do Y" | `automate` |

When a row matches, load that skill by name with your skill tool and follow it, even mid-workflow. Load skills, this one included, with the skill tool rather than by reading their files: a harness keeps loaded skills through context compaction and drops old file reads. Your workflow is a file, so open it again after a compaction. If your harness has no skill tool, open `../<name>/SKILL.md` instead.

## Subagents

- Model choice comes from the user's rules, never from jstack.
- If you cannot start subagents, do the work yourself in sequence.
- Point at files instead of pasting them. Give each writer its own worktree or output path.
- You own every subagent's work. Review its diff and write your own summary.
- The first line of a worker's kickoff is `Load the jstack skill with your skill tool and follow its "Working as a delegate" section before anything else. If you have no skill tool or it cannot load jstack, read <absolute path to this file>.`

## Working as a delegate

When another agent started you, these hold even where your kickoff does not repeat them. The kickoff overrides one only when it says so in so many words.

- Your kickoff sets the bar, and your workflow is the usual way to meet it. Add no gate or review round of your own. With no bar stated, the change must be no worse than its base and pass its own tests.
- Block only for a failing run at this head or a bug a user would hit. Report a problem the base already has in one line.
- Call something blocked or refused only when you can quote the refusal: a hook or permission message, or an error. A command that died quietly or hid its output is a failure to debug, not a block. Rerun it with its output visible and check the tool versions the repo pins before you report.
- Never stop to ask a person a question. If your kickoff leaves open what to build, do the work that doesn't depend on the answer and put the question in your report. Make any other choice you can undo, then say what you chose and why. Stop only for the irreversible actions under Autonomy.
- When your job ends in a PR, open it with `ship`'s open mode, then report. Drive reviews and CI only when your kickoff says to.

## Writing the reply

Lead with what changes for the user. Say which claims are inferred or a guess. Never hand the user a check you could run. The **Reply** line in a workflow lists what people usually want to know. Use what matters this time.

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
| Drive to a finish line unattended ("going to bed", "run until done"), or run a queue of PRs | `autopilot` |
| Stop cleanly so someone can resume | `pause` |
| Big or cross-cutting work, or a multi-PR plan | `big-plan` |
| Clean up temp folders, or free disk: worktrees, simulators, caches | `cleanup` |
