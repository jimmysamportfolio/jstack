# Prototype

You own the decision, not the code. The prototype is thrown away. Speed beats polish here. The rigor is in picking the right design cheaply.

1. Name the decision: which layout, which interaction, which behavior or timing. No decision means no prototype. Use `feature`.
2. When the design space is open, look at prior art, then show the user directions that differ.
3. Build it where it answers fastest, and keep it out of the code that ships. That can be a scratch folder, a small script, or a branch of the real app when it has to sit among real screens and data.
4. When the question is which design, build a few that really differ and make them easy to compare (`try-several-designs`).
5. Observe the thing you are deciding: screenshot each variant and drive it, or log the timing and output.
6. Present the variants, the evidence, tradeoffs and a recommendation. Hand the chosen direction to `feature`.

**Reply:** your recommendation, what showed it, and where the prototype is. Say plainly that it is throwaway.

## Principles for this work

<!-- principles: try-several-designs experience-first -->
- `try-several-designs`: When a choice depends on feel, or a new interaction has no precedent here, compare a few throwaways side by side before you commit. Use `workflows/prototype.md`, or `design-first`'s bakeoff for code.
- `experience-first`: When the easy build and the user's experience conflict, pick the experience. The user is whoever consumes the work, including the next engineer. Every feature and control must earn its place. Don't leave out feedback and error states.
<!-- /principles -->
