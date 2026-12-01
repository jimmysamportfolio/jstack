# Type discipline

Apply when designing types or a signature in any typed language.

Make the compiler reject impossible states, mixed-up primitives and unhandled variants.

- Brand primitives. Two arguments of one primitive type that mean different things get their own types. Validate once, at creation.
- External data is untyped until parsed. JSON, RPC payloads, CLI args, config, env vars and database rows go through a parse function at the boundary that returns the typed model.
- Derive types from the schema that owns the shape instead of writing a parallel one.

For TypeScript, use the `typescript` skill.
