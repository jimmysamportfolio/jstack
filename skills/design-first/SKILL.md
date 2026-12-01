---
name: design-first
description: Sketch the shape before writing code that crosses a function boundary. Trace every system the change touches, sketch two different shapes (types, signatures, module boundaries), and pick one. Use before non-trivial code, or for "design this" or "architect this".
user-invocable: false
---

# Design first

1. Trace every system the change touches.
2. Sketch two different shapes: types, signatures, module boundaries. Name the data shape first.
3. Pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know the least.
4. If workarounds keep repeating, redesign instead of patching.

For a large or contested design, run `bakeoff` instead of sketching alone. Stay in the loop while the implementation fills in, and revisit the shape if the code fights it.
