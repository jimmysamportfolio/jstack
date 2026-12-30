# Bakeoff

Spend on this what the decision is worth.

1. **Frame.** Every candidate gets the same task and the same bar, so the prompt is the contract. State the artifact. Write a short rubric you could grade by, and keep it from the candidates. Give each candidate its own worktree or output folder.
2. **Fan out.** Start a few candidates in parallel. Different models find different shapes, so mix them when the user's rules allow. On one model, give each a different starting idea, or they come out alike. Each gets the task, pointers to shared context, its output path, and a request for a short rationale naming the alternatives it rejected. If one produces nothing, go on with the rest and note it. Without subagents, write the candidates yourself one at a time.
3. **Pick a base.** Read every candidate end to end and score each criterion yourself. When the choice is close, start a read-only judge that gets your rubric, sees the candidates by neutral label and recommends a base. If it disagrees with you, one of you is biased or the rubric is vague, so read both rationales. Pick the base a future maintainer can extend most easily. When tied, pick the cleaner boundary or smaller API.
4. **Graft.** Port what is clearly better in the others, if anything, and fold it in by hand so the result has one mental model. If they converged, ship the consensus. If they wildly diverged, the frame was vague, so reframe and rerun.
5. **Verify** the result like any other output.

**Output:** the artifact, and a short note on the base and why, what you grafted or rejected, and the verification result.
