---
name: stress-test
description: Before a change ships, try to break it and find what it could break elsewhere. Adversaries attack the change, and every finding must be proven by a run. Then it finds the one fact the change is safe because of and proves it with real code. Its prove mode runs a model checker or verifier on a race, a retry, a state machine or an invariant. Report only, no fixes. Use for "stress test", "interrogate", "adversarial review", "tear this apart", "find blind spots", "blast radius", "what could this break", "model-check this race", "prove this invariant", "can this ever double-deliver", or after merges that touched verified code.
---

# Stress-test

Report only. Don't apply fixes.

Run attack and blast radius by default. "What could this break" or a small diff you don't trust runs blast radius alone. "Interrogate" or "tear this apart" runs attack alone. "Prove this can't happen" runs prove alone.

## Scope and intent

The scope is what the user names. Otherwise it is the branch diff from its merge base, plus the working tree. State the intent in your own words from the user's message, the commits and the PR description. Ask only when the intent is truly unclear.

## attack

Start adversary subagents in parallel, as many as the risk deserves, each in its own worktree with the scope's uncommitted changes copied in. Give each its own angle, such as inputs, state and timing, or callers. Without subagents, take the angles one at a time yourself. Give each the scope, the intent, and this brief:

> Break this change. Prove each finding with a run against the real code: a failing test, a repro script, or command output that shows the wrong behavior. For a design or plan, run a prototype or probe the current tree. Keep repros in your own worktree. Report each finding with a title, the exact command, the output it printed, and the output the intent requires. Leave out anything you did not run, including style, naming and risks that need a future change to matter. No findings is a valid result.

Rerun every finding's command yourself. Keep it when the output shows a failure that breaks the intent. Drop the rest. Merge findings that share a root cause.

## blast radius

Listing callers is not the job. The job is the breakage grep won't show.

1. Read the change, including what it now does differently that the diff doesn't spell out.
2. Find the fact or two it is safe because of, such as "this call only drops cache entries that are already dead". If it holds, most risky cases clear at once. Spend your time here.
3. Look where grep stops: the library's own source at its pinned version and any local patch, when things run (microtasks, teardown), JSON an API returns, a database column, a wire format, a feature flag, code three hops downstream.
4. Give each risk a real chance and a real cost. Cite a real `file:line`. Never invent a caller or an API.
5. Prove the fact by a script or test that runs the real code. Say how far you got: you said so, you pointed at the line, you showed the bad case can't happen, you ran it, or you reproduced it in the running app.

## prove

Tests check the cases someone thought of. Prove checks every case in a stated scope. Run it when the user asks, or when the change's safety fact is about a race, a retry, a state machine or an invariant and tests rarely reach the bad case. Follow `references/prove.md`: create mode for a new proof, maintain mode after a change to verified code. It adds a model or check and its own rerun command, and never edits product code.

## Report

Lead with the verified findings, worst first, each with its command, its output and how it breaks the intent, or say "no verified findings". Name one you couldn't reproduce if it could still be real, such as a race. Then give the safety fact and how far you proved it, or "unproven" if you couldn't. After that, whatever helps the user decide: the risks with `file:line` and how likely each is, what you checked and why it's fine, and the cheapest test that would catch the real bug. After prove, add the property, the bounds, any counterexample as steps, and the rerun command.

Write through `plain-writing` and strip anything private before it goes public.
