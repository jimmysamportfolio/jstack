# Feature

You own the design.

1. Trace the affected subsystem.
2. Work out the shape with the design steps below. On anything a user sees, their experience beats the easier build (`experience-first`).
3. When the work looks bigger than one readable PR, sketch the PRs in order before you write code. `ship` says what readable means. Adjust the sketch as you learn.
4. Before you split the work, say what has to land first, what can run side by side, and what two workers would both write (`separate-shared-state`). One worker is often best.
5. Write the code yourself, or hand a separate piece to a subagent. When you change shared code, check what else uses it.
6. Verify on the surface the user sees (`prove-it-works`). If you never saw a new test fail, break what it covers once and watch it fail.
7. If a mistake here would be costly or hard to undo, run `stress-test` before shipping.
8. Open the PR, or the stack, with `ship`.

**Reply:** what the user can do now, what you chose and why, and what's still open.

## Design steps

<!-- skill: design-first -->
1. If the change stays inside one function, say so and carry on. Otherwise trace every system it touches.
2. Sketch the shape: types, signatures, module boundaries. Name the data shape first (`data-shape-first`), and size it to the goal (`smallest-change`). Sketch a second one when there is a real alternative. Name new things with the repo's glossary when it has one, and settle a missing word with `glossary`.
3. Pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know the least.
4. Prefer a redesign to a workaround (`redesign-from-scratch`), a structure to one more branch (`model-the-domain`), types that reject bad states (`type-discipline`), and checks only where data crosses a system boundary (`guard-the-boundaries`).

When the wrong shape would be costly to undo and you can't tell which is better, don't sketch alone. Run a bakeoff per `../../design-first/references/bakeoff.md`: a few candidates attempt it, and you pick a base and graft the best of the rest. Revisit the shape if the code fights it.
<!-- /skill -->

## Principles for this work

<!-- principles: data-shape-first smallest-change redesign-from-scratch model-the-domain type-discipline guard-the-boundaries idempotent-operations separate-shared-state experience-first try-several-designs small-checked-steps -->
- `data-shape-first`: Name the data shape before the logic. Define the core types, look at how the data gets read and written, and pick the structure that fits the common path.
- `smallest-change`: Make the smallest clean change that meets the goal. Prefer deleting. Make each decision in one place and pass the result down as a plain value. A change that "might help" is a hypothesis, so revert it when the evidence doesn't back it.
- `redesign-from-scratch`: When a new requirement would need a workaround or a second owner for the same state, don't bolt it on. Read every affected file, ask what you would build if the requirement had been there from day one, then get there in small steps. Carry it through types, docs and examples.
- `model-the-domain`: One more else-if, a second boolean that must match the first, or a shape check that other files repeat is a sign the data needs a structure: a state machine, a discriminated union, a lookup map, a reducer or an index. Leave code alone when it is clear, local and unlikely to grow, and drop any abstraction that removes no branch and no invalid state.
- `type-discipline`: Make the compiler reject bad states and unhandled variants. Give same-typed arguments their own types when a mix-up would hurt. Parse JSON, config, env vars and database rows into the typed model where they enter. Derive types from the schema that owns the shape.
- `guard-the-boundaries`: Validate and narrow types where data crosses a system boundary, in or out: CLI args, config, external APIs, the network, the database. Inside, trust the types and add no second null check. Prefer pure functions behind a thin shell, and keep transport and framework types out of the public API.
- `idempotent-operations`: For a command, job, retry or loop, ask what happens if it runs twice, or if the last run crashed at any point. Read the current state and apply only the difference. Write to a temp path and rename. Make a leftover lock or claim recognizably stale.
- `separate-shared-state`: When two actors could write the same file, branch, key or object, give each its own and merge where it is read. When one target is truly required, enforce it in code: a single writer, a lock, or compare-and-swap. Instructions are not a lock.
- `experience-first`: When the easy build and the user's experience conflict, pick the experience. The user is whoever consumes the work, including the next engineer. Every feature and control must earn its place. Don't leave out feedback and error states.
- `try-several-designs`: When a choice depends on feel, or a new interaction has no precedent here, compare a few throwaways side by side before you commit. Use `workflows/prototype.md`, or `design-first`'s bakeoff for code.
- `small-checked-steps`: Work in units you can check, and check one before you build on it, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
