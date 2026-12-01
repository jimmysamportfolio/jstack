---
name: sharpen
description: Before starting a task, make sure the agent understood it and make the prompt deeper, not bigger. Restates the goal, asks what a top expert would do differently, teaches the expert words, and rewrites the prompt. Returns the prompt and does not do the task. Use for "sharpen", "restate this", "in your own words", "what are the right words for this", or before sending a big prompt.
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

## words

Teach the expert words for what the user is building, from their own files, code and description, not a summary.

If the description could name more than one problem, first list the two or three it could be, each with the term that names it and the sign that tells it apart. Then teach the words for the most likely one and say why.

1. Give 8 to 12 terms, ranked by how much each would change what gets built. For each: the word, its meaning in one plain sentence, the part of their description it names, one real project or paper that uses it that way with a link, and what it lets them ask an agent for.
2. Pick two or three neighboring fields that solved the same shape of problem under other names. Say what carries over, where the analogy breaks, and which terms come back.
3. Name what they didn't mention but should care about.
4. Rewrite their description with the new words.

Open every link and confirm it uses the term that way. Cut any citation you can't confirm.
