# Model the domain

Apply to stateful logic, code that branches a lot, or a shape assumption repeated across files.

Put the domain in a data structure instead of scattered conditionals. The right structure makes invalid states impossible and deletes branches.

- A state machine instead of scattered booleans or phase checks.
- A typed model instead of loose parameters.
- A map, registry or discriminated union instead of branches spread across files.
- A reducer instead of ad hoc mutations.
- An index, queue or normalized collection where the access pattern calls for it.

Don't force it. Keep boring code when the shape is clear, local and unlikely to grow. Distrust an abstraction that adds indirection without removing a branch or an invalid state.

The sign you skipped this: a feature that grows an if/else chain by one more branch, or a second boolean that must stay in sync with the first.
