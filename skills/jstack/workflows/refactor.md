# Refactor

You own the contract. The structure changes, the behavior does not. If the cleanup reveals a bug or a missing feature, split it out and ship the structural change first.

1. Pin current behavior first: a characterization test, snapshot or equivalence script. Type checks and lint are not a pin. When no committed test covers the behavior, commit the pin as one, oddities included. A scratch script protects nothing after you leave. The pin tests what callers observe, so it survives the reshape (`test-behavior`).
2. Name the structure the code is missing (`model-the-domain`). The reshape must delete branches or invalid states, not add indirection.
3. Name the target shape: the module layout, types and call graph you would build today, with no compatibility layer for the middle steps (`aim-at-the-end-state`). If it crosses a function boundary, use the design steps below.
4. Subtract first (`subtract-before-you-add`): dead code, one-caller wrappers, redundant validators, orphan references.
5. Move in small steps that keep the pin green (`small-checked-steps`). Script the edits (`build-the-tool`). For API reshapes, migrate every caller and delete the old API in the same wave (`migrate-then-delete`). Spot-check every rename against the files, including strings and docs.
6. Prove behavior is unchanged on the real artifact. For larger reshapes, diff old and new outputs with a script.
7. Keep the change only if it lowers reader load somewhere (`minimize-reader-load`). Otherwise revert it.
8. Commit in order: subtraction, reshape, cleanup. For a large reshape, make those separate PRs, with pure moves on their own. Open them with `ship`.

**Reply:** the structure that changed, the pin, the equivalence proof, the reader-load change, what shipped and what got reverted.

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

<!-- principles: subtract-before-you-add model-the-domain smallest-change minimize-reader-load migrate-then-delete aim-at-the-end-state type-discipline build-the-tool small-checked-steps -->
- `subtract-before-you-add`: Remove dead weight first, then build on the simpler base, behind the same or a smaller public surface. Add no check, option or parser for a case nobody has seen. Delete an emptied file instead of leaving a stub. Cut redundant instructions from prompts too.
- `model-the-domain`: When you are about to add one more branch to an if/else chain, a second boolean that must match the first, or a shape check that other files repeat, stop. Use a state machine, a discriminated union, a lookup map, a reducer or an index instead. Leave code alone when it is clear, local and unlikely to grow, and drop any abstraction that removes no branch and no invalid state.
- `smallest-change`: Make the smallest change that meets the goal. Prefer deleting. Make each decision in one place and pass the result down as a plain value. A change that "might help" is a hypothesis, so revert it when the evidence doesn't back it.
- `minimize-reader-load`: A new reader must find where X comes from and what can change it in 30 seconds. Inline wrappers with one caller and layers that only forward. Prefer return values to mutation and locals to shared state. Derive a value instead of keeping two copies in sync. State an invariant once, at the boundary.
- `migrate-then-delete`: When a new internal API replaces an old one, move every caller and delete the old one in the same wave. Point the tests at the new contract and delete tests that only protect the old code. Skip this when an outside user depends on the old API or the project can't take a coordinated breaking change.
- `aim-at-the-end-state`: In a planned rewrite or migration, build toward the target. Don't write compatibility code to keep each middle step smooth. Planned, scoped, reversible breakage in the middle is fine. Say where it is allowed, keep strong checks on what you touch, and run the full checks at the end.
- `type-discipline`: Make the compiler reject bad states and unhandled variants. Give two same-typed arguments with different meanings their own types. Parse JSON, config, env vars and database rows into the typed model where they enter. Derive types from the schema that owns the shape.
- `build-the-tool`: For anything beyond a couple of obvious edits, even once, write the codemod, script or check that does or proves the work. No script means you didn't apply this. Do one unit by hand, then prove the tool by rerunning it on that unit. Make it safe to rerun, keep it small, and commit it when the work outlives the session. Prefer it to fanning out agents. When you do fan out, put the recipe, the check and the limits in one file the workers read and can't edit.
- `small-checked-steps`: Work in units that each end in a check, and don't start the next until this one is green, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
