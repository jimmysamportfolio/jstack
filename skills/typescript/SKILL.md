---
name: typescript
description: TypeScript rules for reading or editing any .ts or .tsx file. Discriminated unions, branded types, no as casts, parsing at boundaries, exhaustive switches.
paths: ["**/*.ts", "**/*.tsx"]
user-invocable: false
---

# TypeScript

Apply jstack's `type-discipline` principle first.

| Rule | Summary |
|---|---|
| Discriminated unions | Model variants with a `kind` literal so impossible states can't exist. No bags of optional fields. |
| Branded types | Brand primitives with `& { readonly __brand: "X" }`. A brand comes from a verifying type guard, never from `as`. |
| Constructive modeling | Build the shape so the illegal value can't be built: `[T, ...T[]]` for non-empty, `start` plus `duration` for a range. |
| Simplest total type | Keep `T[]` while every operation stays total. Strengthen only where the loose type forces `!`, a cast, or a "can't happen" throw. |
| `unknown` over `any` | External data is `unknown`. |
| Schemas before guards | Use the repo's runtime schema library and infer the type from it, such as `z.infer`, before hand-writing a guard. |
| No `as` casts | Cast only after validation. |
| Narrowing order | Discriminant switch, then `in`, then `typeof` or `instanceof`, then a type guard, then `as`. |
| Honest guards | A guard must verify its claim. Name it `isX` or `hasX`. |
| Exhaustiveness | `const _exhaustive: never = x;` in default arms. |
| `satisfies` over `as` | Validates without widening literals. |
| Parse at the boundary | Parse incoming data into a named domain type. `Record<string, unknown>` stops at that parse. |
| Derived types | Reach for `Pick`, `Omit`, `Parameters`, `ReturnType`, `Awaited` and `typeof` before a new interface. |
| Object arguments | Pass objects, not positional args, except on hot paths. |
| Real tests | Don't mock what you can run. Verify UI in a running build. |
| Structured logs | A structured logger with an id to debug from. No `console.log` in shipped code. |
