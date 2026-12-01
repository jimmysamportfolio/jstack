# Smallest change

Apply when sizing a diff, refactoring, or tempted to add an abstraction, a layer or a threaded signal.

- Make the smallest change that solves the problem. Fewer lines beat elegant boilerplate.
- Bias to deletion.
- Make each decision in one place. Put it behind one source of truth and pass the result down as a plain value.
