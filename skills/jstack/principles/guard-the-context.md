# Guard the context

Apply when context fills up: large outputs, long files, repeated reads, fan-out planning.

- Send bulk reading to subagents. Keep their summaries in the main thread, not the raw output.
- Size phases and cap scope: limit files per phase and read only the regions you need.
- Save large outputs to a file and read slices of it.
