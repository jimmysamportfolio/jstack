# Minimize reader load

Apply when shaping or reviewing code that is hard to trace.

Reader load has two parts: layers between the question and the answer, and hidden or mutable state the reader must hold. Cut both.

- Inline layers that only forward: one-caller wrappers, adapters with one implementation, pass-through methods.
- Shrink state scope: returns over mutations, locals over fields, fields over module state, module state over globals. Derive instead of syncing.
- Name an invariant once, at the boundary, not in every consumer.

Test: can a new reader answer "where does X come from?" and "what can change X?" in under 30 seconds?
