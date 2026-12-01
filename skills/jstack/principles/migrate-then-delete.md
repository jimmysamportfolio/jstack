# Migrate then delete

Apply when a new internal API arrives while old callers exist.

Migrate every caller and delete the old API in the same wave. No compatibility layer.

- Update tests to assert the new contract. Delete tests that only protect the old implementation.
- This holds when no outside user depends on the old API and the project can take a coordinated breaking change.
