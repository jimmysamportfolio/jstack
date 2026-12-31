---
name: plain-writing
description: Write and edit any prose so a tired engineer understands it on the first read and it doesn't read as AI-written. Use for any text other people will read, such as a doc, README, PR description, commit message, ticket or message.
user-invocable: false
---

# Plain writing

If `~/.claude/voice.md` exists, follow it for any text another person reads as the user's, and use the pointers below for everything else.

They are what usually gets in the way of a clear sentence. When one makes a sentence worse, ignore it.

## Sentences

- Cut every word that does no work. "In order to" becomes "to".
- Use the short word: "use", not "utilize" or "leverage".
- Write the real symbol, file, flag or command, not a description of it.
- Be specific: not "schema changes can cause issues" but "a column rename fails the build". Give the mechanism or the number.
- Check a claim before you write it. An absolute ("never", "every"), a number or a "verified" needs the line or the run behind it. Cut a hedge only once you've checked what it hedged.
- One idea per sentence. Split one the reader has to reread, and vary the length.
- Active voice. Name who does what.
- Write instructions as commands, with the condition before the step.
- Call each thing by one name everywhere.
- Make every "it", "this" and "they" point at one obvious thing.
- One hedge is usually enough.
- Prefer the literal phrase to an idiom, a metaphor or personified code.

## Shape

- Let the content pick the form. Steps, sets, comparisons and reasoning each read best in a different one.
- Sentence-case headings that carry the point. Go easy on bold.
- No em dashes.
- A doc usually does one job: teach by doing, give steps to a goal, list facts, or explain why. Split a long one that does two.
- A PR body is a one-minute briefing. `ship` has its shape.

## Tells

Readers take these as signs of machine writing. One can be an accident. Several together are a habit.

- "Not X, but Y" and other contrasts nobody asked for.
- One-line closers that restate the paragraph, and generic conclusions.
- Sayings that sound deep: "at its core", "the real question is".
- Run-ups: "here's the thing", "let's dive in".
- Forced threes.
- Trailing "-ing" phrases that add no fact: "..., ensuring reliability".
- Inflated significance and sales words: pivotal, crucial, robust, seamless, groundbreaking.
- "Serves as", "stands as", "boasts" where "is" or "has" would do.
- Vague sources: "experts believe".
- Chatbot residue: "I hope this helps", "Great question", "Let me know if".
- AI words: additionally, delve, enhance, foster, landscape, showcase, testament, underscore, vibrant.
- Abstract nouns where a concrete word exists: substrate, paradigm, north star, flywheel.

Leave a word on this list alone in a quote, a title or a name, or when it's the right technical term.
