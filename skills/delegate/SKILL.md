---
name: delegate
description: How to start, brief, watch and close any other agent, from a quick read-only subagent to a child thread that edits a repo and opens a PR. Use before starting any subagent or child thread, sending a child its next step or a review comment, reading a child's report, keeping the roster, or closing out threads and worktrees.
user-invocable: false
---

# Delegate

## Pick the vehicle

| Work | In T3 | Outside T3 |
|---|---|---|
| Quick read-only work: a search, an audit, a count, research | A native subagent | A native subagent |
| Repo edits from an orchestrator thread (one that plans and doesn't edit) | A child thread, one per repo per PR | A subagent in its own worktree |
| A helper that needs its own checkout from a working thread | `delegate_task` with `isolation: "worktree"` | A subagent in its own worktree |

For several workers at once (slices of an audit, a race, independent checks), follow `references/fanout.md`: one brief shape, every slice gets a result, one report.

An orchestrator never edits repo code itself. If you can't start any agent, do the work yourself in sequence.

## Brief

The brief is all the agent knows. Local instruction files may not load in a child's worktree, so carry the project's rules in it.

If the user or project keeps its own orchestration rules (for example a local instructions file in the orchestrator's folder with a child-brief template), those win over this skill: use their brief template, launch settings and naming.

- First line: `Load the jstack skill with your skill tool and follow its "Working as a delegate" section before anything else. If you have no skill tool or it cannot load jstack, read <absolute path to the jstack SKILL.md>.`
- For a T3 child thread, the next line is exactly `You're a child thread of <who>'s <feature> orchestrator (thread id <id>).` Hooks key on that wording.
- Then: the repo, ticket and branch. "Before editing, state the working directory, the branch and the PR."
- **The job.** The goal, what's decided, file paths with line numbers, what to build, and what done means.
- **How to work.** The repo's own rules, how to verify end to end on real data, kill processes by PID only, never merge, push and open the PR ready. With no remote, commit on the branch and report the head SHA instead. The orchestrator then merges it when the user asks.
- **Report.** What to send back and where: PR link if there is one, head SHA, check and review state, and any question with options and a recommendation.

Set the model and effort explicitly on every launch, from the user's rules.

## Launch a T3 child thread

Call `t3_thread_launch` with every field set: `title` (the orchestrator's exact title, then ` - `, then what this thread does in a few plain words, even for a lone child; no ticket numbers or repo names), `projectId` (from the user's lookup command if their rules name one, else `t3_project_list`; never from memory), `modelSelection` from the user's rules, `workspaceStrategy` `{type: "worktree", baseRef: "origin/main", branch, startFromOrigin: true}` (or `existing_worktree` with `worktreePath`; for a repo with no remote, `baseRef` is its local default branch and `startFromOrigin` is false), a `clientRequestId` you reuse on a retry, and the brief as `message`. Then `t3_thread_wait` with a 30 to 60 second timeout to confirm it is running.

Children can't watch PRs. They report with `t3_thread_send` to the orchestrator's thread id and stop.

## Watch: a wake for every ending

Before your turn ends, every child and PR you wait on needs something that wakes you on success, failure and a stall.

| Waiting on | Wake |
|---|---|
| A child's report | Its `t3_thread_send` wakes you. Add a stall timer: a background `sleep 5400; echo stall` registered with `t3_background_wait`. |
| A PR's checks | In T3: `watch_pull_request` on the PR with `until: "checks"`. T3 doesn't wake you for checks that had already finished, so if the call returns a `checksState` other than pending, act on it now, unless it's the failure you already sent back and the child hasn't pushed a new head yet. Add a stall timer, as for a child, since a check that hangs wakes nothing. Then end your turn. T3 polls every 2 minutes, wakes you on failed checks, passed required checks, new comments or reviews, conflicts and merge-queue drops, and keeps you Working meanwhile. Call it once per PR: the watch stays on across wakes. It stops after 10 comment-only wakes in a row, so watch again if review comments keep coming. Outside T3: a background loop on `gh pr view <n> --json statusCheckRollup,headRefOid` that exits when nothing is pending on the head you're waiting for, with a timeout; skip the head you sent back, whose old failure still shows until the child pushes. |
| A merge | A background loop on `state` and `isInMergeQueue` that exits on merged, closed or left-the-queue, with a timeout. Keep it in T3 too: a merge started from the CLI may not wake the PR watch. |

No timed progress updates: the sidebar shows what's working, and the user asks when they want a write-up.

Start each loop with the harness's own background mode, never a trailing `&` in a normal call, which nothing wakes you from. Register every background check with `t3_background_wait`. Say you're watching only once the wake is running. When it fires, act in the same turn. When a child reports, stop its stall timer.

Outside T3, use the harness's background tasks or wake-ups the same way. With none, poll on a long interval.

## Act on reports

- Read the child's last message with `t3_thread_read` and verify its claims yourself: `gh pr view`, the diff, the data.
- A child's "blocked", "refused" or "can't" is a claim like any other. Find the refusal it quotes, or reproduce the step yourself, before you pass it to the user. With no quoted refusal, send it back to debug.
- Answer its question, send the next step with `t3_thread_send`, or take it to the user with full context. Never leave a child's question sitting.
- Send review comments back to the same child: quote each comment with its file and line and say what fix you expect.
- A failing check or a review finding goes straight back to the child in the same turn. Don't hold it as a question for the user, even while the user has paused other work. Only merges, production promotes, product choices and anything irreversible wait on the user.
- To retry, message the same thread. Launch a new one only if the old one is broken, and first rename it to end in ` - dead` and archive it.
- Merge only when the user asks.

## Roster

Keep a table and put it at the end of `catchup all`: thread (its link, verbatim), repo, ticket, PR (descriptive link), state (working, in review, blocked on what, merged).

A row parked on the user keeps what it waits on in its state ("waits on the user's before/after look") and goes back in front of the user in every status until answered. A parked PR that falls off the list goes stale against main.

## Close out

- When a PR merges or closes, remove its worktree if nothing is uncommitted and every commit is pushed. Otherwise ask.
- Settle each native subagent thread once you've read its result.
- When the feature ships, settle every thread for it, then the orchestrator.
- To hand a child to another orchestrator, send it one message that starts `Orchestrator handover:` and names the new one as `(thread id <id>)`.
