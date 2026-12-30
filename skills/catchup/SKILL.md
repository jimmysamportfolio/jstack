---
name: catchup
description: Catch the user up when they come back. Default covers this chat since their last message, with every decision waiting on them and a pick for each. "across" rebuilds context from past chats, tickets, chat channels and git. "resume" picks up a dead or finished agent's work. "plain" restates the last reply in plain words. "all" covers every thread and PR you track. Use for "catch me up", "ketchup", "status", "where are we", "where did I leave off", "recall my work on X", "take over this branch", or "say that again plainly".
---

# Catchup

Pick the mode from the ask: chat (default), across, resume, plain or all. Keep every mode read-only except resume.

## Shared rules

- Plain words, short sentences, like one person catching up another. Say what changed for the user, not how you did it. "The tests pass", not "CI is green".
- Leave out hashes, paths, commands and counts unless the user needs one to act. Call each PR, branch or agent by a name the user knows.
- Keep it to one quick read. When little happened, a few lines are enough.
- Check live state before you write. Check every number against its source and say so when you correct one.
- An action item is a call only the user can make: a product choice, an approval, an irreversible step, access you lack. Work you can still do yourself is not an action item. Never invent one to fill the reply.
- The reply alone must be enough to decide each one: what it is in plain words, your pick and why, and the link. Add the risk, the other options or the exact command when it would change what they do.

## chat

Cover what changed since the last message the user wrote. Notifications and subagent results are not their messages.

Gather your own work, subagent reports, messages from others in this chat, and the current state of each PR, CI run or agent it touched. Then:

- Open with what waits on the user, or say nothing does. If nothing happened and nothing waits, say so and stop.
- Say what came of each thing they asked for: done, running, failed or not checked. Show it with whatever explains it fastest: the work's own screenshots and videos, a diagram, or a bit of code.
- List the action items, riskiest first, each as long as it needs. When it all gets long, cut something else first.

## across

Rebuild working context across recent chats and the shared record before starting or resuming work.

1. Lock the scope and say it back: the window (default the last 7 days), the topic, and this workspace only. Never read another project's chats without being asked.
2. Mine your chat history. For more than a couple of chats, start parallel subagents on slices, grepping the topic first. Each returns the goal, decisions, open threads, corrections, and artifacts (PRs, tickets, branches).
3. Sweep the shared record whenever the topic names a feature, file or bug: source control, the issue tracker, chat channels, docs, error tracking. Ask each source what the current state is, what was tried and didn't hold, and what users still report. Null results are findings. Say which sources you couldn't reach.
4. Check the PRs, branches and tickets you found against live state with `git` and `gh`.
5. Write where the work stands, each thread's true state (merged, open, uncommitted, reverted, not started), what keeps breaking, reverted fixes included, and the best next move.

## resume

Pick up another agent's work without redoing it.

1. Find the trail: the prior chat's transcript, a decision log, or a pushed branch. Read the last messages first, then scan back for decisions. Parse a long transcript in a subagent.
2. Rebuild the state: branch and worktree, what landed (`git log`, `git diff` against the base), open tasks, decisions.
3. Name the resume point, and hand the rest to the matching jstack workflow.
4. Verify the inherited claims against the original goal on the real artifact. A prior self-report is not proof.

Reply with where the prior agent stopped, what you inherited, the resume point, and the outcome.

## plain

Restate your last message without jargon, more simply and briefly, like one person talking to another.

## all

The whole picture across everything you track, in one quick read.

1. Gather live state: each PR (state, review decision, merge state, checks, open comments), each worker in the roster and its last report (see the `delegate` skill), background watches and what each wakes on, chat channels where you wait on someone, and deploy state if something waits on production.
2. Name only PRs and work this thread owns: the PRs linked to this thread or to a child it started (the harness's thread list shows each thread's PRs). Everything else is out, even the user's own PR, even when someone asks the user about it in a channel you watch, and even when a thread search finds no owner, since the search isn't exhaustive. Mention an outside PR only when it blocks this thread's own work, and say why.
3. Drop what's done. Read the user's own messages: a reply like "ok", "done", a decision they gave, or a step they took closes the item.
4. What needs the user comes first, most urgent on top. Carry an item until it's answered. Then use what fits: what's in flight and what wakes you, who you're waiting on and whether they replied, what merged, shipped or broke since they last looked, and the roster as a table with links.

Leave out history unless it changes a decision.
