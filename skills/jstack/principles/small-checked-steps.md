# Small checked steps

Apply to multi-step work (sweeps, migrations, runs of similar edits) and to how you order commits and PRs.

- Break the work into small units that each end in a state you can check. Don't start the next until the current one is green.
- In a sweep, each unit is: known-good state, one change, run the check, move on. Run the check even when a tool made the edit.
- Deliver in the order that proves the work: the failing test, then the fix. The subtraction, then the reshape. The baseline, then the change. Each commit stands on its own.
