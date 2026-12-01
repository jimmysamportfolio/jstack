# Aim at the end state

Apply to planned rewrites and migrations with clear phase boundaries.

Converge on the target design. Don't keep every intermediate state smooth, because the compatibility code that takes becomes long-lived debt.

- Planned, scoped, reversible breakage in the middle is fine. Say where it is allowed.
- Keep strong checks on the areas you touch while migrating.
- Run full static and runtime checks when the plan completes.
