---
name: grill
description: Agree on the job with the user before big work starts. Says what you'll hand back, what you'll run and what it costs, then asks only the decisions that are hard to undo or that only they can make, each with a recommended answer. "prompt" returns a better prompt and does not do the task. Use for "grill me", "interview me", "sharpen", "restate this", "in your own words", and wherever a workflow names it.
---

# Grill

Agree on the job before anyone starts it. Asked only for a better prompt, use prompt.

1. Say what you think the user wants and why, in two or three sentences. Then say what you'll hand back and how long it will be, what you'll run or build on the way, and roughly how many agents or how much money it takes. A misreading shows up here, where it costs one message to fix.
2. Look up every fact yourself. Bring the user only decisions that are hard to undo or that only they can make, five at most, the biggest first. For each: the question in plain words, what each choice costs, and your pick. Use your harness's question tool if it has one. List your other picks as assumptions they can veto.
3. Ask what you can before you research. Ask again when the research opens a new decision. A question that depends on an open answer waits.
4. When they can't tell which to pick, explain the one idea it turns on, then ask again. When words can't settle it, such as how something looks or feels, build a throwaway with jstack's `prototype` workflow and ask with it on screen.
5. When a word is vague, or two words mean one thing, settle it with `glossary` before you go on.
6. Write down each answer in the user's own words, and mark which picks were yours. Keep it with the project's plan, and point the agents that build from it at that file.
7. Start when they say go. If they told you to carry on without them, or nothing is open, send step 1 with your picks as one short message and start.

While the work runs, tell the user when you decide to change their idea, not in the final report. When it grows well past the size you gave, say so then too.

## prompt

Return a better prompt. Don't do the task. Before rewriting, answer four questions:

1. What would a top professional in this field do here that the user is not asking for?
2. What is the rawest material they would start from, instead of something already digested?
3. Which specific methods and tools would they use?
4. What, other than you or the user, would show the result is right?

Then rewrite the prompt to ask for exactly that. The rewrite asks the agent to prototype any choice an experiment can settle and recommend from what it observed. It leaves product and preference calls that no experiment can settle to the user.
