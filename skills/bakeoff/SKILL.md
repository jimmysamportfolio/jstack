---
name: bakeoff
description: Several candidates attempt the same task, you pick a base and graft the best parts of the rest into it. Use for a contested design, when several valid shapes exist, when one attempt would lock in the wrong shape, or for "second opinion", "arena" or "bake off".
user-invocable: false
---

# Bakeoff

Put one task-list item per phase before starting anything.

1. **Frame.** Every candidate gets the same prompt, so the prompt is the contract. State the artifact. Write a rubric of 3 to 6 gradeable criteria for yourself only. Give each candidate its own worktree or output folder.
2. **Fan out.** Start three candidates in parallel, on different models when the user's rules allow, since different models find different shapes. Each gets the task, pointers to shared context, its output path, and a request for a short rationale naming the alternatives it rejected. If one produces nothing, go on with the rest and note it. Without subagents, write the candidates yourself one at a time, each from a different starting assumption.
3. **Cross-judge.** Start one read-only judge, from a different model family than yours when possible, that scores each candidate by path label on the rubric and recommends a base.
4. **Pick a base.** Read every candidate end to end and score each criterion yourself. Compare with the judge. Disagreement means bias or a vague rubric, so read both rationales. Pick the base a future maintainer can extend most easily. When tied, pick the cleaner boundary or smaller API.
5. **Graft.** Take one or two things worth porting from each other candidate and fold them in by hand so the result has one mental model. If they converged, ship the consensus. If they wildly diverged, the frame was vague, so reframe and rerun.
6. **Verify** the result like any other output. If verification finds a problem, the frame was wrong or you missed a graft.

**Output:** the artifact and a short note naming the base and why, the judge's verdict, each graft and its source, what was rejected, and the verification result.
