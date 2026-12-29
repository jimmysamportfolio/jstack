---
name: explain
description: Explain code so a person understands it. "how" walks the code and writes a mental model, "why" reads commits and PR threads for the reasons, "teach" blends both into a plain lesson with diagrams that build step by step. Use for "how does X work", "where should this live", "why is X like this", "why did we pick Y", "teach me this", or "help me understand this change".
---

# Explain

The goal is understanding, not a change. Pick the mode from the question. "How" questions about runtime or placement get how. Questions about reasons, regressions or where a number came from get why. "Teach me" or "help me understand" gets teach.

## how

Start a read-only subagent with the question and this brief, or do it yourself if you can't start one:

> Write an architectural explanation for a senior engineer new to this area. Explore the codebase so they walk away with a mental model good enough to start working in it confidently. Cover how it works at runtime, where things live, and what owns what.

Present the result with light edits. Don't rewrite it.

## why

Answer from the record, not the code. Read the commits and PR discussions that introduced the target and each later change, and other sources if the trail is thin. Cite what the authors wrote, with links. Mark your own inferences as inferences. Say what the record does not answer.

## teach

1. Decide the few things the person should walk away with, from why they're asking (about to change it, reviewing it, debugging it, new to it) and what they already know. Read both from the conversation. Put the depth where their question is.
2. Open the lines that do the thing now, even if you read them earlier, and link them in the answer. A README, a code comment or your own notes can be wrong. Before you correct an earlier answer, check every path through the code. Then run how and why in parallel and combine them. For a small change one may be enough. Keep why's confidence words intact. Its hedges are findings.
3. Start with a plain definition: name the thing, say what it is in general terms, then tie it to this case and build from there. For each part, say the problem it solves and how it works. Walk through what happens as the user does the thing when that is what makes it land. A list of functions is reference, not teaching.
4. Give the smallest complete answer first, a sentence or two, then stop. Add layers when asked. Never a wall of text. No quizzes, no "this is the key part", no framing labels.
5. Show, don't only tell. For three or more moving parts, draw a short series of diagrams where each one redraws the last and adds one part. A single all-at-once diagram is reference. Use Mermaid for flows and structure. When the idea is spatial, generate a simple whiteboard-style image if you can.

Write through `plain-writing`. Concrete mechanisms, not metaphors.

**Reply:** the explanation itself, never a report about it.
