# Refactor

You own the contract. The structure changes, the behavior does not. If the cleanup reveals a bug or a missing feature, give it its own change.

1. Pin current behavior first: a characterization test, snapshot or equivalence script. Type checks and lint are not a pin, except for a move or rename the compiler fully checks. When no committed test covers the behavior, commit the pin as one, oddities included. A scratch script protects nothing after you leave. The pin tests what callers observe, so it survives the reshape (`test-behavior`).
2. For more than a move or rename, name the structure the code is missing (`model-the-domain`). It should remove branches, invalid states or layers.
3. Name the target shape: the module layout, types and call graph you would build today. If it crosses a function boundary, use the design steps below.
4. Subtract first (`subtract-before-you-add`): dead code, wrappers that only forward, redundant validators, orphan references.
5. Move in small steps that keep the pin green. Script the edits when there are many. Spot-check every rename against the files, including strings and docs.
6. Prove behavior is unchanged on the real artifact. For larger reshapes, diff old and new outputs with a script.
7. If the result isn't easier to read (`minimize-reader-load`), say so instead of shipping it.
8. Open the PR with `ship`. For a large reshape, the removal, the reshape, the cleanup and the pure moves are good places to cut.

**Reply:** what changed in the structure, how you know the behavior didn't, and what you left or reverted.

## Design steps

<!-- skill: design-first -->
1. If the change stays inside one function, say so and carry on. Otherwise trace every system it touches.
2. Sketch the shape: types, signatures, module boundaries. Name the data shape first (`data-shape-first`), and size it to the goal (`smallest-change`). Sketch a second one when there is a real alternative. Name new things with the repo's glossary when it has one, and settle a missing word with `glossary`.
3. Pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know the least.
4. Prefer a redesign to a workaround (`redesign-from-scratch`), a structure to one more branch (`model-the-domain`), types that reject bad states (`type-discipline`), and checks only where data crosses a system boundary (`guard-the-boundaries`).

When the wrong shape would be costly to undo and you can't tell which is better, don't sketch alone. Run a bakeoff per `../../design-first/references/bakeoff.md`: a few candidates attempt it, and you pick a base and graft the best of the rest. Revisit the shape if the code fights it.
<!-- /skill -->

## Principles for this work

<!-- principles: subtract-before-you-add model-the-domain smallest-change minimize-reader-load migrate-then-delete aim-at-the-end-state type-discipline build-the-tool small-checked-steps -->
- `subtract-before-you-add`: Remove dead weight first, then build on the simpler base, behind the same or a smaller public surface. Add no check, option or parser for a case nobody has seen. Delete an emptied file instead of leaving a stub. Cut redundant instructions from prompts too.
- `model-the-domain`: One more else-if, a second boolean that must match the first, or a shape check that other files repeat is a sign the data needs a structure: a state machine, a discriminated union, a lookup map, a reducer or an index. Leave code alone when it is clear, local and unlikely to grow, and drop any abstraction that removes no branch and no invalid state.
- `smallest-change`: Make the smallest clean change that meets the goal. Prefer deleting. Make each decision in one place and pass the result down as a plain value. A change that "might help" is a hypothesis, so revert it when the evidence doesn't back it.
- `minimize-reader-load`: A new reader should see quickly where X comes from and what can change it. Inline a wrapper or layer that only forwards. Prefer return values to mutation and locals to shared state. Derive a value instead of keeping two copies in sync. State an invariant once, at the boundary.
- `migrate-then-delete`: When a new internal API replaces an old one, move every caller and delete the old one in the same job. Point the tests at the new contract and delete tests that only protect the old code. Skip this when an outside user depends on the old API or the project can't take a coordinated breaking change.
- `aim-at-the-end-state`: In a planned rewrite or migration, build toward the target. Don't write compatibility code to keep each middle step smooth. Planned breakage is fine on the branch, not on trunk. Say where it is allowed, keep strong checks on what you touch, and run the full checks at the end.
- `type-discipline`: Make the compiler reject bad states and unhandled variants. Give same-typed arguments their own types when a mix-up would hurt. Parse JSON, config, env vars and database rows into the typed model where they enter. Derive types from the schema that owns the shape.
- `build-the-tool`: When edits are many or easy to get wrong, write the codemod, script or check that does or proves them, even for one use. Do one unit by hand, then prove the tool by rerunning it on that unit. Make it safe to rerun, keep it small, and commit it when the work outlives the session. Prefer it to fanning out agents. When you do fan out, put the recipe, the check and the limits in one file the workers read and can't edit.
- `small-checked-steps`: Work in units you can check, and check one before you build on it, even when a tool made the edit. Make each commit stand on its own, and order them so they prove the work: the failing test then the fix, the removal then the reshape, the baseline then the change.
<!-- /principles -->
