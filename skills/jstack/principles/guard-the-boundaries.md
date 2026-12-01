# Guard the boundaries

Apply when wiring validation, error handling or framework adapters.

Validate, narrow types and handle errors where data crosses a system boundary: CLI args, config, external APIs, the network. Inside, trust the types. No re-validation and no redundant null checks. Parse raw data into domain types at the boundary and keep transport and framework types out of the public API. Business logic lives in pure functions. The shell that calls them stays thin.

Two tests. Is this data crossing a boundary right now? If not, the check is redundant. Can this be a pure function the shell calls? If yes, extract it.
