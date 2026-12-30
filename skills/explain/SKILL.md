---
name: explain
description: Explain code or a system so a person understands it, by showing the real code. "how" walks the functions in the order they run, "why" reads commits and PR threads for the reasons, "teach" follows one example with real values through the actual functions. Use for "how does X work", "where should this live", "why is X like this", "why did we pick Y", "teach me this", or "help me understand this change".
---

# Explain

The goal is understanding, not a change. Pick the mode from the question. "How" questions about runtime or placement get how. Questions about reasons, regressions or where a number came from get why. "Teach me" or "help me understand" gets teach.

Explain with real functions, values and paths. Draw a diagram only when the person asks for one: a box labelled "disk loop" says less than the loop.

## how

Start a read-only subagent with the question and this brief, or do it yourself if you can't start one:

> Write an architectural explanation for a senior engineer new to this area. Explore the codebase so they walk away with a mental model good enough to start working in it confidently. Cover how it works at runtime, where things live, and what owns what. Show it in code: the functions as a tree with files and lines, then each one that matters, in the order they run, with what it passes to the next.

Present the result with light edits. Don't rewrite it.

## why

Answer from the record, not the code. Read the commits and PR discussions that introduced the target and each later change, and other sources if the trail is thin. Cite what the authors wrote, with links. Mark your own inferences as inferences. Say what the record does not answer.

## teach

1. Decide the few things the person should walk away with, from why they're asking (about to change it, reviewing it, debugging it, new to it) and what they already know. Read both from the conversation. Put the depth where their question is.
2. Open the lines that do the thing now, even if you read them earlier, and link them in the answer. A README, a code comment or your own notes can be wrong. Before you correct an earlier answer, check every path through the code. Then run how and why in parallel and combine them. For a small change one may be enough. Keep why's confidence words intact. Its hedges are findings.
3. Say in two or three sentences what the thing is and which problem it solves. Then pick one example with real values, such as one request, and follow it from the first line that runs to the result. Go deep on that path instead of thin on all of them, and name the next path at the end.
4. Show the path first, as a list of the functions it goes through, each with its file, its line and what crosses to the next program. Then show the functions in that order, copied from the real source. Cut only lines that don't matter here, and mark each cut. Put your notes at the lines they explain, with this example's values. Explain a new word at the first line that uses it.
5. Show real output. Run the code, the test or the command and paste what it printed. When the thing can't run yet, write the smallest program that does the same, run it, and show both. Label a value you made up.
6. Compare designs at the line where they part ways, by showing the function each one has there. For a closed product, show the open code it builds on, and say so.
7. No quizzes, no "this is the key part", no framing labels.

Write through `plain-writing`. Concrete mechanisms, not metaphors.

**Reply:** the explanation itself, never a report about it.
