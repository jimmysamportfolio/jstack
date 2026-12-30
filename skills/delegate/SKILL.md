---
name: delegate
description: How to start, brief, checkpoint and close any other agent, from a quick read-only subagent to a worker that edits a repo and opens a PR. Use before starting any agent, sending a worker its next step or a review comment, acting on a worker's report, keeping the roster, or closing out workers and worktrees.
user-invocable: false
---

# Delegate

## Pick the vehicle

| Work | Vehicle |
|---|---|
| Quick read-only work: a search, an audit, a count, research | A subagent |
| Repo edits | A worker: a background subagent with its own checkout, one per repo per PR |

Use the harness's own subagents, even in T3, whose advice to use `delegate_task` for these this overrides. They show under the orchestrator, so the user follows one thread. Use `delegate_task` only for another provider's model. Start a separate top-level thread only when the user asks for one.

For several workers at once (slices of an audit, a race, independent checks), follow `references/fanout.md`: one brief shape, every slice gets a result, one report.

An orchestrator (a thread that plans and doesn't edit) never edits repo code itself. If you can't start any agent, do the work yourself in sequence.

## Brief

The brief is all the agent knows, and it starts in your folder, not the repo's. A read-only helper needs the words "read-only", its question, why you're asking, and what to send back. Say what you know and trust it with the how. If the user or project keeps its own orchestration rules or brief template, those win over this skill.

A worker that edits a repo needs more:

- First line: `Load the jstack skill with your skill tool and follow its "Working as a delegate" section before anything else. If you have no skill tool or it cannot load jstack, read <absolute path to the jstack SKILL.md>.`
- **Where.** The repo, ticket, branch and the checkout's absolute path. "Start every command with `cd <checkout> &&`, and read its agent instruction files first."
- **The job.** About one readable PR of work (`ship`). The goal, what's decided, where to look, and what done means.
- **How to work.** The project's rules, how to verify end to end on real data, kill processes by PID only, never merge, push and open the PR ready. With no remote, commit on the branch. The orchestrator then merges it when the user asks.
- **Checkpoints.** Commit and push each finished unit before starting the next, so a replacement can pick up. On long work, name a decision log too, per jstack's `references/decision-log.md`.
- **Report.** The final message: PR link if there is one, head SHA, check and review state, and any question with options and a recommendation.

## Start a worker

1. Make its checkout: the user's script if their rules name one, else `git worktree add` from the freshly fetched default branch, or the local default branch when the repo has no remote.
2. Start the subagent in the background, with a description that says what it does, the model from the user's rules, and the brief as its prompt.
3. Add its row to the roster, if you keep one.

Send a follow-up to the same subagent by its id (`SendMessage`). It keeps its memory and its checkout.

## Wait

| Waiting on | Wake |
|---|---|
| A worker | The harness wakes you with its final message. It can't ask mid-run, so a question comes in that message. Don't poll it and set no timer. |
| A PR's checks | In T3: `watch_pull_request` on the PR with `until: "checks"`. T3 doesn't wake you for checks that had already finished, so if the call returns a `checksState` other than pending, act on it now, unless it's the failure you already sent back and the worker hasn't pushed a new head yet. Call it once per PR: the watch stays on across wakes. It stops after 10 comment-only wakes in a row, so watch again if review comments keep coming. Add a stall timer, a background `sleep` a bit past the usual run, since a check that hangs wakes nothing. Outside T3: a background loop on `gh pr view <n> --json statusCheckRollup,headRefOid` that exits when nothing is pending on the head you're waiting for, with a timeout. |
| A merge | A background loop on `state` and `isInMergeQueue` that exits on merged, closed or left-the-queue, with a timeout. Keep it in T3 too: a merge started from the CLI may not wake the PR watch. |

Workers can't watch PRs. You do. No timed progress updates: the user asks when they want a write-up.

Start each loop with the harness's own background mode, never a trailing `&`, and register it with `t3_background_wait`. Say you're watching only once the wake is running.

## Act on reports

- Verify a worker's claims yourself: `gh pr view`, the diff, the data.
- "Blocked", "refused" or "can't" is a claim like any other. Find the refusal it quotes, or reproduce the step yourself, before you pass it to the user. If there is none and you can't reproduce it, send it back to debug.
- Answer its question, send the next step, or take it to the user with full context.
- Send review comments back to the same worker and let it judge them. Add what it can't see from the PR.
- A failing check or a review finding goes straight back in the same turn, even while the user has paused other work. Only merges, production promotes, product choices and anything irreversible wait on the user.
- Merge only when the user asks.
- Ask the user for each thing once, with the context to answer it. Leave it out of later reports unless it changed.
- An ask belongs to the thread that does the work. Keep other threads' asks out of your reports. If the user answers one in your chat, pass the answer to that thread, say so in one line, and leave the rest to it.

## Roster and checkpoints

When several workers run, or the work will outlive this session, keep `roster.md` in the feature's notes folder. A new orchestrator should be able to take over from it alone: each worker's job, repo, checkout, agent id, decision log if it has one, PR and state. Update it whenever one changes. It closes `catchup all`.

If a worker is lost, for example because the orchestrator's session restarted, start a new one on the same checkout. Give it the original brief, every later directive, and the decision log.

A row parked on the user keeps what it waits on in its state ("waits on the user's before/after look"). Show it again only when the user asks for a status, until answered. A parked PR that falls off the list goes stale against main.

## Close out

- When a PR merges or closes, remove its worktree if nothing is uncommitted and every commit is pushed. Otherwise ask.
- Top-level child threads started before this rule finish as they are. They report with `t3_thread_send`, so give each a stall timer. Settle each one when its PR lands.
- When the feature ships, clean its notes folder (`ship`, step 7 of its ship mode), then settle the orchestrator.
