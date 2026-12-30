# Feature

You own the design. Delegate the typing, stay in the lead.

1. Trace the affected subsystem.
2. Work out the shape with the design steps below. On anything a user sees, their experience beats the easier build (`experience-first`).
3. When the work looks bigger than one readable PR, sketch the PRs in order before you write code. `ship` says what readable means. Adjust the sketch as you learn.
4. Write the throughput check as four task-list items. Mark one `n/a: <reason>` rather than dropping it.
   - Blocking first steps: gates that run before any fan-out.
   - Independent workstreams: disjoint files or layers run in parallel. Shared writes go one at a time.
   - Shared state: split the target by default (`separate-shared-state`).
   - Smallest safe split: if one worker is best, say why.
5. Hand the code to a subagent with file paths, the named data shape, and success criteria. Port improvements to shared code to every consumer and verify each.
6. Verify on the surface the user sees (`prove-it-works`). Inconclusive or wrong-surface checks are not a pass. For each new test, break the behavior it covers and confirm it fails (`test-behavior`).
7. Rebase into small ordered commits (`small-checked-steps`).
8. If the design is contested, run `stress-test` before shipping.
9. Open the PR, or the stack, with `ship`.

Coupled work (one feature, one migration) goes to a single owner who fans out after the blocking phase. Fan out at the top only for slices that produce independent results.

**Reply:** what you built, what you chose and why, the throughput check, open decisions. Tables for design alternatives.

## Design steps

<!-- skill: design-first -->
1. Trace every system the change touches.
2. Sketch two different shapes: types, signatures, module boundaries. Name the data shape first (`data-shape-first`), and size both to the goal (`smallest-change`). Name new things with the repo's glossary when it has one, and settle a missing word with `glossary`.
3. Pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know the least.
4. If the change would need a workaround, a special case or a second owner for the same state, redesign instead of patching (`redesign-from-scratch`).
5. Check the pick against these jstack principles: a structure instead of one more branch (`model-the-domain`), types that reject bad states (`type-discipline`), and validation only where data crosses a system boundary (`guard-the-boundaries`).

When the design is contested, several shapes are valid, or one attempt would lock in the wrong one, don't sketch alone. Run a bakeoff per `../../design-first/references/bakeoff.md`: three candidates attempt it, you pick a base and graft the best of the rest. Stay in the loop while the implementation fills in, and revisit the shape if the code fights it.
<!-- /skill -->

## Principles for this work

<!-- principles: data-shape-first smallest-change redesign-from-scratch model-the-domain type-discipline guard-the-boundaries idempotent-operations separate-shared-state experience-first try-several-designs small-checked-steps -->
- `data-shape-first`: Name the data shape before the logic. Define the core types, list every way the data gets read and written, and pick the structure that fits the common path. Do shared groundwork (types, tests, CI) first, right after dead code goes.
- `smallest-change`: Make the smallest change that meets the goal. Prefer deleting. Make each decision in one place and pass the result down as a plain value. A change that "might help" is a hypothesis, so revert it when the evidence doesn't back it.
- `redesign-from-scratch`: When a new requirement would need a workaround, a special case or a second owner for the same state, don't bolt it on. Read every affected file, ask what you would build if the requirement had been there from day one, then get there in small steps. Carry it through types, docs and examples.
- `model-the-domain`: When you are about to add one more branch to an if/else chain, a second boolean that must match the first, or a shape check that other files repeat, stop. Use a state machine, a discriminated union, a lookup map, a reducer or an index instead. Leave code alone when it is clear, local and unlikely to grow, and drop any abstraction that removes no branch and no invalid state.
- `type-discipline`: Make the compiler reject bad states and unhandled variants. Give two same-typed arguments with different meanings their own types. Parse JSON, config, env vars and database rows into the typed model where they enter. Derive types from the schema that owns the shape.
- `guard-the-boundaries`: Validate, narrow types and handle errors only where data crosses a system boundary, in or out: CLI args, config, external APIs, the network, the database. Inside, trust the types and add no second null check. Keep business logic in pure functions behind a thin shell, and keep transport and framework types out of the public API.
- `idempotent-operations`: For a command, job, retry or loop, ask what happens if it runs twice, or if the last run crashed at any point. Read the current state and apply only the difference. Write to a temp path and rename. Make a leftover lock or claim recognizably stale.
- `separate-shared-state`: When two actors could write the same file, branch, key or object, give each its own and merge where it is read. When one target is truly required, enforce it in code: a single writer, a lock, or compare-and-swap. Instructions are not a lock.
- `experience-first`: When the easy build and the user's experience conflict, pick the experience. The user is whoever consumes the work, including the next engineer. Every feature and control must earn its place. Get alignment, spacing, transitions, feedback and error states right.
- `try-several-designs`: When the codebase has no precedent, or the choice depends on feel, build two or three throwaways and compare them side by side before you commit. Use `workflows/prototype.md`, or `design-first`'s bakeoff for code.
- `small-checked-steps`: Work in units that each end in a check, and don't start the next until this one is green, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
