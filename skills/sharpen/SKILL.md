---
name: sharpen
description: Before starting a task, make sure the agent understood it and make the prompt deeper, not bigger. Restates the goal, asks what a top expert would do differently, and rewrites the prompt. Returns the prompt and does not do the task. Use for "sharpen", "restate this", "in your own words", or before sending a big prompt.
---

# Sharpen

Return a better prompt. Don't do the task.

Pick the mode from the ask. With no clear ask, run restate then deepen.

## restate

Say in your own words what the user wants and the problem behind it, in two or three sentences. Stop there if that was the ask. A misreading shows up here, where it costs one message to fix.

## deepen

Before rewriting, answer four questions:

1. What would a top professional in this field do here that the user is not asking for?
2. What is the rawest material they would start from, instead of something already digested?
3. Which specific methods and tools would they use?
4. What, other than you or the user, would show the result is right?

Then rewrite the prompt to ask for exactly that. The rewrite asks the agent to prototype any choice an experiment can settle and recommend from what it observed. It leaves product and preference calls that no experiment can settle to the user.
