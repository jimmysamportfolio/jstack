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

## Principles for this work

<!-- principles: subtract-before-you-add enforce-lessons -->
- `subtract-before-you-add`: Remove dead weight first, then build on the simpler base, behind the same or a smaller public surface. Add no check, option or parser for a case nobody has seen. Delete an emptied file instead of leaving a stub. Cut redundant instructions from prompts too.
- `enforce-lessons`: Writing the same instruction a second time? Replace it with something that fails when broken: a type, a lint, a runtime check or a script. If it needs judgment, make it prominent and add an example of the failure. `learn` runs this end to end.
<!-- /principles -->
