# Fix root causes

Apply when debugging.

Fix the fault, not the place it surfaced. The root cause is the first place the system did something it should not, or failed to handle a state it should handle.

- Reproduce first. Ask "why" until the answer is a wrong decision in the code. When stuck, instrument and read the real state.
- Ask whether the triggering state is legitimate. If it is, handle it where the code broke. If it should never exist, a check there hides the bug, so find what produced it. Guards, retries, swallowed errors, clamped values and dropped state are the usual hiding places.
- Fix the pattern, not the instance. Find every place with the same fault.
- If the deciding fact took a deep dig, propose the cheap always-on signal that would have shown it at first look.
