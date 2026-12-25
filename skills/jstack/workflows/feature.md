# Feature

You own the design. Delegate the typing, stay in the lead.

1. Trace the affected subsystem.
2. Run `design-first` for the shape. Name the data shape before the logic (`data-shape-first`), and when the requirement would need a workaround, a special case or a second owner for the same state, reshape the design instead of bolting it on (`redesign-from-scratch`). On anything a user sees, their experience beats the easier build (`experience-first`). When several shapes are valid, run `bakeoff` instead.
3. Write the throughput check as four task-list items. Mark one `n/a: <reason>` rather than dropping it.
   - Blocking first steps: gates that run before any fan-out.
   - Independent workstreams: disjoint files or layers run in parallel. Shared writes go one at a time.
   - Shared state: split the target by default (`separate-shared-state`).
   - Smallest safe split: if one worker is best, say why.
4. Hand the code to a subagent with file paths, the named data shape, and success criteria. Port improvements to shared code to every consumer and verify each.
5. Verify on the surface the user sees (`prove-it-works`). Inconclusive or wrong-surface checks are not a pass. For each new test, break the behavior it covers and confirm it fails (`test-behavior`).
6. Rebase into small ordered commits (`small-checked-steps`).
7. If the design is contested, run `stress-test` before shipping.
8. Open the PR with `ship`.

Coupled work (one feature, one migration) goes to a single owner who fans out after the blocking phase. Fan out at the top only for slices that produce independent results.

**Reply:** what you built, what you chose and why, the throughput check, open decisions. Tables for design alternatives.
