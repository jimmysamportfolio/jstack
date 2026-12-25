# Write a skill

You own the skill's voice.

1. Frontmatter has `name` and a `description` that says when to use it. Referenced files exist. Cross-skill links resolve by name.
2. When in doubt, delete (`subtract-before-you-add`). Keep only text that changes a decision. Tell the agent to do the thing, and explain only when the rule is confusing without a reason.
3. Point at files that already hold the facts (types, READMEs, config) instead of restating them. Delegate to other skills by name.
4. If a rule can be checked by a script, write the script (`enforce-lessons`).
5. Test it: for structural skills, run it on a real case. For subjective ones, read it as a cold agent would.
6. Open the PR with `ship`.

A workflow you keep repeating that no skill covers is a candidate for a new skill. Say so.

**Reply:** what the skill does, the key choices, how you checked it.
