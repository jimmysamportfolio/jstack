# Pause

You own a clean stop that a cold-start agent can resume. Only on an explicit ask to pause.

1. Stop at a safe point. Finish the current step or back out of it. Start nothing new and cancel running subagents.
2. Take no irreversible action to pause. No new PR or push unless one was already out.
3. Commit uncommitted work as one `wip:` commit on the current branch. If the tree is broken, say so in one line of the commit body.
4. Write a resume note to a file, with at least the goal, what's proven so far and the next step. Point at an existing decision log instead of copying it.

**Reply:** where you are, what is on disk versus in your head, the commits and whether the tree is clean, and the first step on resume.
