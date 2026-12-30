# jstack

My agent skills, in the open [Agent Skills](https://agentskills.io) format: one folder per skill with a `SKILL.md`. Any model and any harness that reads that format can use them.

jstack is my version of [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (MIT). It keeps what makes pstack good: proof by running code, the smallest change, root causes, and findings verified by a run. It folds about 60 skills and playbooks into eight I type, and it names no model or harness. See [NOTICE.md](NOTICE.md).

## The skills I type

| Skill | When |
|---|---|
| `grill` | Before big work: agree on what you get, what it costs and the decisions only you can make. |
| `explain` | Understanding: a big topic broken down into concepts and how they connect, how code works, or why it is that way. |
| `catchup` | Coming back: this chat, across chats, resuming an agent, a plain restatement, or everything in flight. |
| `stress-test` | Before it ships: adversaries try to break it, the one fact it is safe because of gets proven, and a model checker proves races and invariants. |
| `ship` | Getting it merged: open the PR, drive reviews and CI, land a verified stack. |
| `devin-loop` | Fix and answer Devin Review's findings in a loop until Devin approves or holds the PR for a person. |
| `learn` | Agents keep messing up: turn a lesson into a check, a type, a lint or a skill edit. |
| `automate` | Something should run on its own: pick a runner, create the job, prove it once. |

`jstack` loads on its own for any coding task. It restates the goal, picks a workflow, applies the principles, and calls its helper skills (`delegate`, `design-first`, `glossary`, `test-first`, `no-comments`, `plain-writing`, `measure`, `typescript`, `verify-app`). Those are hidden from the slash menu.

## Layout

- `skills/jstack/`: the main skill. An agent opens one `workflows/` file per task, and that file carries the principles and the short helper skills for its kind of work. `principles/` holds the one source copy of each. Edit it there, then run `scripts/build-principles`.
- `skills/<name>/`: the typed skills and helper skills.
- `skills/impeccable`, `find-skills`, `socratic-tutor`: mirrored from `~/.agents/skills` by `scripts/sync.sh`.
- `.agents/skills`: a link to `skills/`, the path agents scan in a repo.
- `.claude-plugin/`: manifests that let claude.ai, Claude Desktop and Cowork install the repo as a plugin marketplace.

## Source of truth

This repo is the source for jstack. `~/.agents/skills/<name>` links into `skills/<name>` here, and each harness reads it from there.

The three mirrored skills keep `~/.agents/skills` as their source. A launchd job (`com.jimmysam.agent-skills-sync`) runs `scripts/sync.sh` every hour and at login. It copies only those three folders, commits only them, and runs only when the checkout is on `main`, so work on jstack is never swept in. Logs go to `~/Library/Logs/agent-skills-sync.log`. To stop mirroring a skill, remove its line from `SKILLS` and delete its folder.

## Checks

`scripts/check-agnostic.sh` fails when a jstack skill names a model, a reasoning level, a subagent type or a harness. Only `delegate` and `automate` may name T3 tools.

`scripts/build-principles --check` fails when a workflow's copy of a principle or a helper skill is stale, or when a principle has no workflow or moment.

`scripts/test-check-words` tests the `glossary` skill's check on throwaway repos.

Run all three before every PR.

## Using it elsewhere

- **claude.ai, Claude Desktop, Cowork:** Customize > Plugins > Add marketplace > `jimmysamportfolio/jstack`, install `jstack`, turn on Sync automatically.
- **Another machine, any agent:** `npx skills add jimmysamportfolio/jstack -g`.
- **Cloud agents:** they pick up `.agents/skills` when they work in this repo.
