# Test behavior

Apply when writing, changing or keeping a test.

A test is a claim about what users of the code can observe: return values, errors, state they can read back, and effects on outside systems. Private helpers, internal call order and intermediate data are implementation.

Judge each test against two imagined edits:

- Break the behavior. If the test still passes, it proves nothing. Usual causes: a loose assertion, an expected value computed by the code under test, an assertion on data the test built itself.
- Change the internals and keep every observable result. If the test fails, it is pinned to the implementation.

Keep tests that catch the first edit and survive the second. Drive the code through its public interface with a concrete input and derive the expected value from the requirement. Pair "this never happens" with a case where it does. Assert the error type callers branch on, not the message.
