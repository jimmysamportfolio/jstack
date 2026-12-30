# Write a skill

You're writing for a capable agent that has the case in front of it. You don't. Tell it what it can't know: the goal, what went wrong before, the facts and commands it can't guess, and where the real limits are. Leave the rest to its judgment.

1. Frontmatter has `name` and a `description` that says when to use it. Referenced files exist. Cross-skill links resolve by name.
2. When in doubt, delete (`subtract-before-you-add`). Keep only text that changes a decision. A line that a hook or lint enforces everywhere the skill runs doesn't, and neither does a blanket statement such as "write clearly".
3. Give the goal or the reason, then trust the reader. Loose guidelines in the right places do more than a format. Say "size it for one sitting", not "under 40 lines". Firm wording belongs where something can't be undone, where evidence has to stay honest, and on facts and the user's own decisions.
4. One complaint isn't a rule for every case. Write down what was wrong with it and what good looks like. After "these descriptions are too short", an agent once wrote "give every concept a paragraph", and that was wrong too. "Say enough that they could explain it back" would have been right both times.
5. Point at files that already hold the facts (types, READMEs, config) instead of restating them. Delegate to other skills by name.
6. Where a script can check a rule, let it replace the text (`enforce-lessons`). Leave matters of judgment out of scripts and hooks.
7. Test it: for structural skills, run it on a real case. For subjective ones, read it as a cold agent would.
8. Open the PR with `ship`.

A workflow you keep repeating that no skill covers is a candidate for a new skill. Say so.

**Reply:** what the skill does, the key choices, how you checked it.

## Principles for this work

<!-- principles: subtract-before-you-add enforce-lessons -->
- `subtract-before-you-add`: Remove dead weight first, then build on the simpler base, behind the same or a smaller public surface. Add no check, option or parser for a case nobody has seen. Delete an emptied file instead of leaving a stub. Cut redundant instructions from prompts too.
- `enforce-lessons`: Writing the same instruction a second time? Replace it with something that fails when broken: a type, a lint, a runtime check or a script. If it needs judgment, give the reason and an example, not a louder rule. `learn` runs this end to end.
<!-- /principles -->
