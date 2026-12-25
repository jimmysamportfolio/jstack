# Prototype

You own the decision, not the code. The prototype is thrown away. Speed beats polish here. The rigor is in picking the right design cheaply.

1. Name the decision: which layout, which interaction, which behavior or timing. No decision means no prototype. Use `feature`.
2. When the design space is open, gather prior art and let the user pick directions before you build.
3. Build in a scratch folder outside production source. For visuals, plain HTML, CSS and JS with a hot-reload server. For behavior or timing, the smallest script that exercises the question. No framework, no tests, no abstractions.
4. When the question is which design, build two or three behind one switcher, each labeled (`try-several-designs`).
5. Observe the thing you are deciding: screenshot each variant and drive it, or log the timing and output.
6. Present the variants, the evidence, tradeoffs and a recommendation. Hand the chosen direction to `feature`.

**Reply:** variants, evidence, tradeoffs, recommendation, scratch path. Say plainly that it is throwaway.
