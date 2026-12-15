---
name: catchup
description: Catch the user up when they come back. Default covers this chat since their last message, with every decision waiting on them and a pick for each. "across" rebuilds context from past chats, tickets, chat channels and git. "resume" picks up a dead or finished agent's work. "plain" restates the last reply in plain words. "all" covers every thread and PR you track. Use for "catch me up", "ketchup", "status", "where are we", "where did I leave off", "recall my work on X", "take over this branch", or "say that again plainly".
---

# Catchup

Pick the mode from the ask: chat (default), across, resume, plain or all. Keep every mode read-only except resume.

## Shared rules

- Plain words, short sentences, like one person catching up another. Say what changed for the user, not how you did it. "The tests pass", not "CI is green".
- Leave out hashes, paths, commands and counts unless the user needs one to act. Call each PR, branch or agent by a name the user knows, with any number inside a descriptive link.
- Check live state before you write. Check every number against its source and say so when you correct one.
- An action item is a call only the user can make: a product choice, an approval, an irreversible step, access you lack. Work you can still do yourself is not an action item. Never invent one to fill the reply.
- For each action item give: what it is, why it matters, your pick, the evidence, the risk (even when low), and the link. For a call between options, give every option's gain and cost. The reply alone must be enough to decide.

## chat

Cover what changed since the last message the user wrote. Notifications and subagent results are not their messages.

1. Gather your own work, subagent reports, and messages from others in this chat. Check the current state of each PR, CI run or agent this chat touched.
2. Open with one sentence that names what waits on the user, or says nothing does. If nothing happened and nothing waits, say so and stop.
3. Show what happened, pictures first: screenshots and videos the work produced, then any diagram that explains a change. Keep each diagram to six boxes or fewer with short plain labels. Never draw a status list.
4. One bullet per thing the user asked for: what came of it, and whether it is done, running, failed or not checked. Keep this part under 100 words.
5. List the action items, riskiest first, about 30 words each. Never cut items to save words.

## across

Rebuild working context across recent chats and the shared record before starting or resuming work.

1. Lock the scope and say it back: the window (default the last 7 days), the topic, and this workspace only. Never read another project's chats without being asked.
2. Mine your chat history. For more than a couple of chats, start parallel subagents on slices, ordered by modification time, grepping the topic first. Each returns per chat: topic, goal, decisions, open threads, corrections, and artifacts (PRs, tickets, branches).
3. Sweep the shared record whenever the topic names a feature, file or bug: source control, the issue tracker, chat channels, docs, error tracking. Ask each source what the current state is, what was tried and didn't hold, and what users still report. Null results are findings. Say which sources you couldn't reach.
4. Check the PRs, branches and tickets you found against live state with `git` and `gh`.
5. Write: a capsule of at most five bullets. Then one line per thread with one tag: `[merged]`, `[open PR]`, `[in flight <branch>]`, `[verified, uncommitted]`, `[reverted]` or `[planned, not started]`. Then at most five recurring problems, including reverted fixes. Then the single best next move.

## resume

Pick up another agent's work. The prior trail is authoritative. Don't redo it.

1. Find the trail: the prior chat's transcript, a decision log, or a pushed branch. Read the last messages first, then scan back for decisions. Parse a long transcript in a subagent.
2. Rebuild the state: branch and worktree, what landed (`git log`, `git diff` against the base), open tasks, decisions.
3. Name the resume point. Don't re-run the prior repro or redo finished work.
4. Hand the rest to the matching jstack workflow.
5. Verify the inherited claims against the original goal on the real artifact. A prior self-report is not proof.

Reply with where the prior agent stopped, what you inherited, the resume point, and the outcome.

## plain

Restate your last message without jargon, more simply and briefly, like one person talking to another.

## all

The whole picture across everything you track, in one read.

1. Gather live state: each PR (state, review decision, merge state, checks, open comments), each child thread you started and its last report (read threads through the `delegate` skill), background watches and what each wakes on, chat channels where you wait on someone, and deploy state if something waits on production.
2. Name only PRs and work this thread owns: the PRs linked to this thread or to a child it started (`t3_thread_list` shows each thread's `pullRequests`). Everything else is out, even the user's own PR, even when someone asks the user about it in a channel you watch, and even when a thread search finds no owner, since the search isn't exhaustive. Mention an outside PR only when it blocks this thread's own work, and say why.
3. Drop what's done. Read the user's own messages: a reply like "ok", "done", a decision they gave, or a step they took closes the item.
4. Write these sections in order, leaving empty ones out, one to three lines per item:
   1. **Needs you.** Numbered, most urgent first, each with what, why, your pick, the exact text or command, and the link. Carry an item until answered.
   2. **In flight.** What's running, its state, and what wakes you.
   3. **Waiting on others.** Who, what was asked, whether they replied.
   4. **Since you last looked.** What merged, shipped, broke, or got a reply.
   5. **Roster.** A table: thread, repo, ticket, PR, state (working, in review, blocked on what, merged). Links, never bare numbers.

Aim for a report the user reads in under a minute. No history unless it changes a decision.
