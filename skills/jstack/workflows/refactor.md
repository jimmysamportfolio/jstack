# Refactor

You own the contract. The structure changes, the behavior does not. If the cleanup reveals a bug or a missing feature, split it out and ship the structural change first.

1. Pin current behavior first: a characterization test, snapshot or equivalence script. Type checks and lint are not a pin.
2. Name the structure the code is missing (`principles/model-the-domain.md`). The reshape must delete branches or invalid states, not add indirection.
3. Name the target shape: the module layout, types and call graph you would build today. Run `design-first` if it crosses a function boundary.
4. Subtract first: dead code, one-caller wrappers, redundant validators, orphan references.
5. Move in small steps that keep the pin green. For API reshapes, migrate every caller and delete the old API in the same wave. Spot-check every rename against the files, including strings and docs.
6. Prove behavior is unchanged on the real artifact. For larger reshapes, diff old and new outputs with a script.
7. Keep the change only if it lowers reader load somewhere. Otherwise revert it.
8. Commit in order: subtraction, reshape, cleanup. Open the PR with `ship`.

**Reply:** the structure that changed, the pin, the equivalence proof, the reader-load change, what shipped and what got reverted.
