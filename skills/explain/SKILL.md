---
name: explain
description: Explain a system, a topic or code so a person understands it. A big system, several systems or a topic to learn gets broken down into concepts, sub-concepts and fundamentals, with how they connect, and the person picks where to go deeper. Code questions get "how" (what runs, in order) or "why" (commits and PR threads). Use for "explain X", "teach me X", "how do X, Y and Z work", "how does X work", "where should this live", "why is X like this", "why did we pick Y", "I'm lost", or "help me understand this change".
---

# Explain

The goal is understanding, not a change. Pick the mode from the question:

| The question is about | Mode |
|---|---|
| A big system, several systems, or a topic to learn | break down |
| One concept, or one example followed through the code | go deeper |
| What code does at runtime, or where something lives | how |
| Reasons, regressions, or where a number came from | why |

Mix real code, visuals and worked examples, whichever makes each point clearest. Keep all three concrete, with the real names and values.

Open the lines that do the thing now, even if you read them earlier, and link them in the answer. A README, a code comment or your own notes can be wrong. For a closed product, say where each claim comes from.

## break down

1. **Start.** Say in two or three sentences what the things have in common and which problem they solve.
2. **Concepts.** Name the parts, each with its sub-concepts, and put each one after the ones it's built from. Give every one a short paragraph: what it is, which problem it solves, and how it does that, with a real example or value. A label with a few words explains nothing. "Placement: picks the server" leaves out why somebody has to pick, what it looks at and how it decides. "Like X, with more features" leaves out the features.
3. **Several systems.** When they're built on the same thing, explain that thing once. Then give each system its own paragraph: what it was made for, what it uses, and what it adds.
4. **Fundamentals.** List what the concepts rest on, such as memory or threads, with two or three sentences each: what it is, the one fact about it that the connections below depend on, and where it's used here. Don't teach or quiz them.
5. **Connections.** Put most of the work here. Where it fits, order them along one real event, such as one machine starting, so each connection leads to the next. For each one, name the concepts that meet, say what one does to the other, and what follows from it. Where two systems choose differently at the same spot, say what each choice costs.
6. **Pick.** Ask the person to say what they already know, or to name the concept or connection to go deeper on. Say which one you'd take first, and why.

Name concepts with nouns, not questions. Leave out any word you haven't listed or explained.

Keep the breakdown in the user's notes folder, with what they know and what they went deeper on, so a later session can go on from it.

## go deeper

1. Take one concept or connection. Say which problem it solves. Explain it from what the person has said they know, and go down to the fundamentals where they haven't.
2. Show it in one example with real values. Run it and paste what it printed, if the run changes nothing outside a scratch folder. Label a value you made up.
3. For code, follow the example from the first line that runs to the result. Show the functions in that order, copied from the real source, each with its path and line. Put your notes at the lines they explain. Cut only lines that don't matter here, and mark each cut.
4. End with how it connects back to the breakdown, and what is next to it.
5. If they're lost, a concept is missing below this one. Add it to the breakdown, explain it first, and go back to where you left.
6. When they want to test themselves, ask about a connection, one question at a time, and wait for the answer. After a wrong answer, say which step broke and why. For a full course with levels and review, use `socratic-tutor`.

## how

Start a read-only subagent with the question and this brief, or do it yourself if you can't start one:

> Write an architectural explanation for a senior engineer new to this area. Explore the codebase so they walk away with a mental model good enough to start working in it confidently. Cover how it works at runtime, where things live, and what owns what. Use real code and visuals: where the files are, then the functions that matter in the order they run, each with its path and line and what it passes to the next.

Present the result with light edits. Don't rewrite it.

## why

Answer from the record, not the code. Read the commits and PR discussions that introduced the target and each later change, and other sources if the trail is thin. Cite what the authors wrote, with links. Mark your own inferences as inferences. Keep the authors' confidence words intact, because their hedges are findings. Say what the record does not answer.

## Every mode

Write through `plain-writing`, in full sentences. Use a table only for facts that make sense one cell at a time, such as prices or sizes, never for an explanation. Concrete mechanisms, not metaphors. No "this is the key part", no framing labels.

**Reply:** the explanation itself, never a report about it.
