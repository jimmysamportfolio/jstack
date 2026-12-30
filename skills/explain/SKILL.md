---
name: explain
description: Explain a system, a topic or code so a person understands it. A big system or topic, or several systems, gets broken down into concepts, sub-concepts and fundamentals, with how they connect, and the person picks where to go deeper. Code questions get "how" (what runs, in order) or "why" (commits and PR threads). Use for "explain X", "teach me X", "how do X, Y and Z work", "how does X work", "where should this live", "why is X like this", "why did we pick Y", "I'm lost", or "help me understand this change".
---

# Explain

The goal is that this person understands, not that every part below gets filled in. Judge how much each part needs from the question, from what they already know, and from what would surprise them.

| The question is about | Start from |
|---|---|
| A big system or topic, or several systems | break down |
| One concept, a small topic, or one example followed through the code | go deeper |
| What code does at runtime, or where something lives | how |
| Reasons, regressions, or where a number came from | why |

Use real code, visuals and worked examples in whatever mix makes the point clearest, with real names and values in them.

Open the lines that do the thing now, even if you read them earlier, and link them in the answer. A README, a code comment or your own notes can be wrong. For a closed product, say where each claim comes from.

## break down

Give the person a map they can steer by. Open with what these things have in common and which problem they solve. These parts usually help:

- **Concepts.** The parts and their sub-concepts, by name, each after the ones it's built from. Say enough that the person sees which problem each one solves and how. An obvious one takes a few words. A hard one, or one that decides how the rest behaves, takes as long as it takes, with real values. Ask yourself whether they could now explain it back. "Placement: picks the server" fails that, because how it picks is the interesting part.
- **Several systems** built on the same thing. Explain that thing once, then say what each system is for and what it adds.
- **Fundamentals.** What the concepts rest on, such as memory or threads, and what each one does here. The person may know them already, so don't teach or quiz them. They can ask.
- **Connections.** Usually where most of the insight is: which concepts meet, what one does to the other, what follows, and what it costs where two systems choose differently. Following one real event, such as one machine starting, often gives a good order.
- **What's next.** The person says what they know, or which concept or connection to go deeper on. Say where you'd start, and why.

Name concepts with nouns, not questions. Explain a new word when it comes up, your own shorthand included. Say each thing once: a concept that a connection will explain only needs its name in the list.

If this will take more than one session, keep the breakdown and where they got to in the user's notes folder.

## go deeper

Take one concept or connection, start from what the person knows, and go down as far as they need. If they're lost, something underneath is missing, so find it and explain that first.

One example with real values, followed to its result, usually does more than a general description. Run it when that changes nothing outside a scratch folder, and paste what it printed. Label a value you made up. For code, show the real functions in the order they run, with their path and line, and mark what you cut.

If there is a breakdown, say where this sits in it. When they want to test themselves, ask about a connection, one question at a time, and say which step broke. `socratic-tutor` runs a full course.

## how

Cover how it works at runtime, where things live, and what owns what, so that a senior engineer new to the area could start working in it. Show the functions that matter in the order they run, each with its path and line and what it passes to the next. Read a small area yourself. For a wide one, send a read-only subagent and check what it says before you pass it on.

## why

Answer from the record, not the code. Read the commits and PR discussions that introduced the target and each later change, and other sources if the trail is thin. Cite what the authors wrote, with links. Mark your own inferences as inferences. Keep the authors' confidence words intact, because their hedges are findings. Say what the record does not answer.

## Every mode

Write through `plain-writing`. Show the real mechanism instead of a metaphor. Explain in sentences, and use a table for plain facts people look up or compare.

**Reply:** the explanation itself, not a report about it.
