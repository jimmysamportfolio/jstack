# Idempotent operations

Apply to commands, lifecycle steps and loops that run amid crashes and retries.

Every state-changing operation converges to the right state however many times it runs and wherever the last run stopped.

- Derive each step from the state that exists, not from what the last run meant to do. Read the current state, compare it to the goal, apply only the difference.
- Anything a run leaves behind (a lock, a temp file, a half-written record, a claimed job) must be recognizably stale to the next run. Write to a temp path and rename it into place.

Test: what happens if this runs twice? What if the last run crashed at every possible point?
