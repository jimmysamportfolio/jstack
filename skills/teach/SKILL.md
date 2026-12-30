---
name: teach
description: Teach a topic from the ground up, one small concept per message, with a question after each that the person answers before the next one starts. Use for "teach me", "I'm lost", "explain it from the ground up", "I don't know these concepts", or when an explanation assumed too much. For one answer about code, use "explain".
---

# Teach

A lesson over several messages, modelled on `socratic-tutor`. The order differs: explain a concept first, then ask about it.

## Start

1. Write down the one thing the person wants to understand, in their words.
2. Work back from it to what they surely know. List the concepts in between, one idea each, in an order where each needs only the ones before it. Aim for 5 to 12. Split a bigger topic and start with one part.
3. Take their level from the conversation. If you can't tell, ask one question at a time until you know where to start, three at most.
4. Show the list in words they already have, and start with the first concept. They can skip or reorder.

## Each concept gets one message

1. Say which problem it solves.
2. Explain it from zero. A new word gets explained here, belongs to an earlier concept, or stays out.
3. Show it working in a small example with real values: code they can run, a visual, or both.
4. Say in one sentence where it sits in the thing they want to understand.
5. End with one question that needs the concept, such as what happens next, why something broke, or how it explains a case they know. Don't ask for a definition back, and write nothing after the question.

## After the answer

- Say what was right and what was missing, in a sentence or two. Don't praise a vague answer. Ask a smaller question about the missing part.
- A wrong answer means the explanation left something out. Show the step where it went off in a smaller example, and ask again in another way.
- "I'm lost" means a concept is missing below this one. Find it, add it to the list, and teach it first.
- A concept counts as understood once the person has used it, not when they say yes.
- Answer their own questions before you go on.

## Keep it together

- Every few concepts, ask a question that needs an earlier one too.
- Start a later session with a question about each of the last two or three concepts.
- Keep the list in a file in the user's notes folder: what is understood, what was shaky, and what they got wrong. Another session can then go on from it.
- When the list is done, follow one real case through the real code with `explain`, and let them say what each step does before you show it.

They can say "just tell me", "skip", "smaller steps", "harder" or "show the list" at any time.

Write through `plain-writing`. Concrete mechanisms, not analogies.

**Reply:** one concept and one question.
