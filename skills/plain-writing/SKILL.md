---
name: plain-writing
description: Write and edit any prose so a tired engineer understands it on the first read and it doesn't read as AI-written. Use for every reply, doc, README, PR description, commit message, ticket and message.
user-invocable: false
---

# Plain writing

If `~/.claude/voice.md` exists, follow it for any text another person reads as the user's, and use the rules below for everything else.

## Docs: pick one mode

Tutorial (learn by doing, every step shows a result), how-to (steps to a goal, action only), reference (dry facts that mirror the thing described), or explanation (why, with opinion allowed). One document, one mode. Split and link instead of mixing.

PR descriptions and commit messages follow every rule below. A PR body is a briefing a reviewer reads in under a minute. Link logs and tables instead of pasting them.

## Sentences

- Cut every word that does no work. "In order to" becomes "to".
- Use the short word: "use", not "utilize" or "leverage".
- Write the real symbol, file, flag or command, not a description of it.
- Be specific: not "schema changes can cause issues" but "a column rename fails the build". Give the mechanism or the number.
- One idea per sentence. Split instructions over about 20 words and other sentences over about 25.
- Active voice. Name who does what.
- Write instructions as commands, with the condition before the step.
- Call each thing by one name everywhere.
- Make every "it", "this" and "they" point at one obvious thing.
- One hedge at most.
- No idioms, metaphors or personified code where a literal phrase exists.

## Punctuation and format

- No em dashes, en dashes or hyphens used as dashes. Use a period or a comma.
- A colon goes before a list or an example, never as a mid-sentence connector.
- Periods, not semicolons. No slashes. Straight quotes. Serial commas.
- Sentence-case headings that carry the point.
- Numbered lists for sequences, bullets otherwise. Introduce a list with a full sentence.
- Don't bold every name. No bold label that restates its line.
- No decorative emojis.

## Cut these tells

- "Not X, but Y" and other contrasts nobody asked for.
- One-line closers that restate the paragraph, and generic conclusions.
- Sayings that sound deep: "at its core", "the real question is".
- Run-ups: "here's the thing", "let's dive in".
- Forced threes.
- Trailing "-ing" phrases that add no fact: "..., ensuring reliability".
- Inflated significance and sales words: pivotal, crucial, robust, seamless, groundbreaking.
- "Serves as", "stands as", "boasts". Say "is" or "has".
- Vague sources: "experts believe".
- Chatbot residue: "I hope this helps", "Great question", "Let me know if".
- AI words: additionally, delve, enhance, foster, landscape, leverage, showcase, testament, underscore, vibrant.
- Abstract metaphor nouns: surface, substrate, primitive, harness, scaffolding, paradigm, north star, flywheel.

When a rule makes a sentence worse, fix the sentence another way. Leave a watched word alone inside a quote, a title or a name.
