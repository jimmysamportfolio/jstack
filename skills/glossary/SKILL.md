---
name: glossary
description: Keep one short list of a project's own words, so the user, the agents and the code call each thing by one name. Settles a vague or doubled word, records it once the user approves it, and checks new names in the code against it. "learn" teaches the expert words of a field the user is new to. Use for "what should we call this", "settle the words", "build a glossary", "what are the right words for this", and before you edit a GLOSSARY.md.
user-invocable: false
---

# Glossary

The list is `GLOSSARY.md` at the root of the repo, or a `## Words` section in the README when the repo allows no other Markdown. Create it with the first settled word.

```
**Copy**: one agent's own running version of a customer's system. (Approved 2026-12-30)
Not: sandbox, environment
Not in prose: instance
```

## Settle a word

1. Say which two things the word could mean, or which two words mean one thing.
2. Offer two or three names, each in a sentence somebody would really say about this project, and say which you'd pick.
3. The user picks. Nobody else adds, changes or removes a word. Until they pick, mark yours `(Proposed)`.
4. Write it down at once, then use it in replies, tickets, names in the code and screens. When the user says a `Not` word, ask which thing they mean.

## What goes in

- What the thing is, kept short. How it works, commands and decisions go elsewhere.
- Only this project's words. "Timeout" and "retry" don't belong.
- `Not` lists words that new names in the code may not use. Before you add one, run the check with `--all` and see how much it hits. An everyday code word such as `type` or `state` goes under `Not in prose`, which nothing checks.
- Cut a word when the project stops using it.

## Check

`scripts/check-words <repo>` fails on a name declared in a line you added that uses a `Not` word of an approved entry, and on an entry with no `(Approved <date>)` or `(Proposed)`. Rename what it finds. Never edit the list to make it pass.

## learn

Teach the expert words for what the user is building, from their own files, code and description, not a summary.

If the description could name more than one problem, first list what it could be, each with the term that names it and the sign that tells it apart. Then teach the words for the most likely one and say why.

1. Give the terms that would change what gets built, biggest first. Say what each means in plain words, which part of their description it names and what it lets them ask an agent for, with a link to a real use.
2. If another field solved the same problem under other names, say what carries over and where it breaks down.
3. Name what they didn't mention but should care about.
4. Rewrite their description with the new words.

Open every link and confirm it uses the term that way. Cut any citation you can't confirm.
