# Perf

You own the measurement. Tie every fix to a measurement. Don't read source instead of measuring.

1. Capture a baseline on the real surface. Name what limits the number before you change anything (`explain-the-number`). Vet it with `measure`.
2. Trace the code to ground hypotheses. Try these in order, cheapest first, and stop when one meets the target:
   1. Don't do it. Stop work whose result nothing uses.
   2. Do it, but don't do it again.
   3. Do it less.
   4. Do it later.
   5. Do it when they're not looking.
   6. Do it concurrently.
   7. Do it cheaper.
3. Plan the fix from the trace. Run `design-first` if it crosses a function boundary. Verify each attempt before the next.
4. Capture an after trace and compare the artifacts with a script, not by eye.
5. Cite the measurement in the PR and open it with `ship`.

For a sustained push on one metric, use `hillclimb`.

**Reply:** baseline, after, delta, artifact path.
