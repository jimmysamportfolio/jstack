---
name: design-first
description: Sketch the shape before writing code that crosses a function boundary. Trace every system the change touches, sketch the types, signatures and module boundaries, and compare alternatives when there are real ones. Use before non-trivial code, or for "design this", "architect this", "second opinion" or "bake off".
user-invocable: false
---

# Design first

1. If the change stays inside one function, say so and carry on. Otherwise trace every system it touches.
2. Sketch the shape: types, signatures, module boundaries. Name the data shape first (`data-shape-first`), and size it to the goal (`smallest-change`). Sketch a second one when there is a real alternative. Name new things with the repo's glossary when it has one, and settle a missing word with `glossary`.
3. Pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know the least.
4. Prefer a redesign to a workaround (`redesign-from-scratch`), a structure to one more branch (`model-the-domain`), types that reject bad states (`type-discipline`), and checks only where data crosses a system boundary (`guard-the-boundaries`).

When the wrong shape would be costly to undo and you can't tell which is better, don't sketch alone. Run a bakeoff per `references/bakeoff.md`: a few candidates attempt it, and you pick a base and graft the best of the rest. Revisit the shape if the code fights it.
