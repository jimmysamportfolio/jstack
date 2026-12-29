---
name: delegate
description: How to start, brief, checkpoint and close any other agent, from a quick read-only subagent to a nested worker that edits a repo and opens a PR. Use before starting any agent, sending a worker its next step or a review comment, acting on a worker's report, keeping the roster, or closing out workers and worktrees.
user-invocable: false
---

# Delegate

## Pick the vehicle

| Work | In T3 | Outside T3 |
|---|---|---|
| Quick read-only work: a search, an audit, a count, research | A native subagent | A native subagent |
| Repo edits | A nested worker (`delegate_task`), one per repo per PR | A subagent in its own worktree |

Nested workers show under the orchestrator, so the user follows one thread. Start a separate top-level thread only when the user asks for one.

For several workers at once (slices of an audit, a race, independent checks), follow `references/fanout.md`: one brief shape, every slice gets a result, one report.

An orchestrator (a thread that plans and doesn't edit) never edits repo code itself. If you can't start any agent, do the work yourself in sequence.

## Brief

The brief is all the agent knows, and it starts in your folder, not the repo's. If the user or project keeps its own orchestration rules or brief template, those win over this skill.

- First line: `Load the jstack skill with your skill tool and follow its "Working as a delegate" section before anything else. If you have no skill tool or it cannot load jstack, read <absolute path to the jstack SKILL.md>.`
- **Where.** The repo, ticket, branch and the checkout's absolute path. "Run every command from the checkout, and read its agent instruction files first. Before editing, state the checkout, the branch and the PR."
- **The job.** The goal, what's decided, file paths with line numbers, what to build, and what done means.
- **How to work.** The project's rules, how to verify end to end on real data, kill processes by PID only, never merge, push and open the PR ready. With no remote, commit on the branch. The orchestrator then merges it when the user asks.
- **Checkpoints.** Commit and push each finished unit before starting the next. Log each decision in the file you name, per jstack's `references/decision-log.md`.
- **Report.** The final message: PR link if there is one, head SHA, check and review state, and any question with options and a recommendation.

## Start a nested worker

1. Make its checkout: the user's script if their rules name one, else `git worktree add` from the freshly fetched default branch, or the local default branch when the repo has no remote. Leave `isolation` out. T3 can only isolate the orchestrator's own project, which can't pick one repo out of a folder of many.
2. Call `delegate_task` with `title` (what it does in a few plain words), `role: "implementation"`, `target` with the model and effort from the user's rules, a `clientRequestId` you reuse on a retry, and the brief as `task`.
3. Add its row to the roster.

Send a follow-up with `t3_thread_send` to its `childThreadId`. The worker keeps its memory and its checkout.

## Wait

| Waiting on | Wake |
|---|---|
| A nested worker | T3 wakes you with its final message when its turn ends, and when it asks a question. Answer that with `t3_pending_request`, or take it to the user. Don't poll it and set no timer. |
| A PR's checks | In T3: `watch_pull_request` on the PR with `until: "checks"`. T3 doesn't wake you for checks that had already finished, so if the call returns a `checksState` other than pending, act on it now, unless it's the failure you already sent back and the worker hasn't pushed a new head yet. Call it once per PR: the watch stays on across wakes. It stops after 10 comment-only wakes in a row, so watch again if review comments keep coming. Add a stall timer (a background `sleep 5400; echo stall`), since a check that hangs wakes nothing. Outside T3: a background loop on `gh pr view <n> --json statusCheckRollup,headRefOid` that exits when nothing is pending on the head you're waiting for, with a timeout. |
| A merge | A background loop on `state` and `isInMergeQueue` that exits on merged, closed or left-the-queue, with a timeout. Keep it in T3 too: a merge started from the CLI may not wake the PR watch. |

Workers can't watch PRs. You do. No timed progress updates: the user asks when they want a write-up.

Start each loop with the harness's own background mode, never a trailing `&`, and register it with `t3_background_wait`. Say you're watching only once the wake is running. When it fires, act in the same turn.

## Act on reports

- Verify a worker's claims yourself: `gh pr view`, the diff, the data.
- "Blocked", "refused" or "can't" is a claim like any other. Find the refusal it quotes, or reproduce the step yourself, before you pass it to the user. With no quoted refusal, send it back to debug.
- Answer its question, send the next step, or take it to the user with full context. Never leave a question sitting.
- Send review comments back to the same worker: quote each comment with its file and line and say what fix you expect.
- A failing check or a review finding goes straight back in the same turn, even while the user has paused other work. Only merges, production promotes, product choices and anything irreversible wait on the user.
- Merge only when the user asks.
- Ask the user for each thing once, with the context to answer it. Leave it out of later reports unless it changed.
- An ask belongs to the thread that does the work. Keep other threads' asks out of your reports. If the user answers one in your chat, pass the answer to that thread, say so in one line, and leave the rest to it.

## Roster and checkpoints

Keep `roster.md` in the feature's notes folder, and put it at the end of `catchup all`. One row per worker: what it does, repo, ticket, branch, checkout, `childThreadId`, decision log, PR (descriptive link), and state (working, in review, blocked on what, merged). Update it whenever a row changes, so a new orchestrator can pick up from the file alone.

If a worker is lost, start a new one on the same checkout. Give it the original brief, every later directive, and the decision log.

A row parked on the user keeps what it waits on in its state ("waits on the user's before/after look"). Show it again only when the user asks for a status, until answered. A parked PR that falls off the list goes stale against main.

## Close out

- When a PR merges or closes, remove its worktree if nothing is uncommitted and every commit is pushed. Otherwise ask.
- Top-level child threads started before this rule finish as they are. They report with `t3_thread_send`, so give each a stall timer. Settle each one when its PR lands.
- When the feature ships, settle the orchestrator.
