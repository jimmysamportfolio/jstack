---
name: design-first
description: Sketch the shape before writing code that crosses a function boundary. Trace every system the change touches, sketch two different shapes (types, signatures, module boundaries), and pick one. Use before non-trivial code, or for "design this", "architect this", "second opinion" or "bake off".
user-invocable: false
---

# Design first

1. Trace every system the change touches.
2. Sketch two different shapes: types, signatures, module boundaries. Name the data shape first (`data-shape-first`), and size both to the goal (`smallest-change`). Name new things with the repo's glossary when it has one, and settle a missing word with `glossary`.
3. Pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know the least.
4. If the change would need a workaround, a special case or a second owner for the same state, redesign instead of patching (`redesign-from-scratch`).
5. Check the pick against these jstack principles: a structure instead of one more branch (`model-the-domain`), types that reject bad states (`type-discipline`), and validation only where data crosses a system boundary (`guard-the-boundaries`).

When the design is contested, several shapes are valid, or one attempt would lock in the wrong one, don't sketch alone. Run a bakeoff per `references/bakeoff.md`: three candidates attempt it, you pick a base and graft the best of the rest. Stay in the loop while the implementation fills in, and revisit the shape if the code fights it.
