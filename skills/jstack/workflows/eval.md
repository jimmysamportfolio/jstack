# Eval

Scale the design to the change: skip full evals for mechanical fixes, and use only the controls that can change the merge decision.

Blinding rules:
- Nothing a candidate sees hints at an experiment, such as a folder called eval or a prompt that mentions a judge.
- The candidate prompt reads like a real user request. State the goal, not the experiment.
- Don't ask candidates which skills or principles they used. Grade from the code and the transcript.
- Don't tell a candidate other candidates exist.
- The judge sees outputs by neutral labels, never by which variant or model made them. When comparing two variants, one judge scores both sets in one pass on one scale. For pairwise judging, swap A/B order across two passes (count order flips as ties) to cancel position bias, and check whether winners are simply longer (verbosity bias).

Steps:
1. Name the variant under test and what success looks like. Freeze the variants, tasks, grading checks, exclusion rule, and promote threshold before running. Pair the variant against an unmodified control arm on the same tasks and model. Add a negative-control task when the edit could over-trigger or bloat unrelated work. For multi-part edits, run an ablation (minimal subset or leave-one-out) so dead clauses do not ride along.
2. Define deterministic behavioral checks first. Write a short rubric only for what a judge must score, and hold both back from candidates.
3. Set up one clean working folder per candidate with the variant in place and the context a real task would have.
4. Pilot baseline once to rule out ceiling or floor effects before scaling up. Then start the candidates in parallel on the same prompt, each in its own folder (`delegate`'s fanout). Run more than one independent trial when stochastic variance could flip the verdict, report the spread, and call gaps inside noise inconclusive.
5. Grade deterministically first, then start one blinded judge with the rubric. Skip the judge when deterministic checks decide the outcome.
6. Check what each candidate actually read from its transcript, not its self-report. Read only this workspace's transcripts. Confirm treatment opened the variant and control never read sibling variants, git history, or other runs. When some runs drop out or never open the version they were given, in either arm, report totals over every run you started before any smaller slice.
7. Read every output yourself and compare with the judge. Disagreement means bias or a vague rubric. When output quality is human-read prose or judgment, include blinded baseline-vs-variant pairs so the user can judge quality directly.

**Reply:** the variant, checks and rubric, per-candidate notes, the judge's verdict if one ran, any blinded pairs, your synthesis, and whether to promote, trim or reject the variant.

## Principles for this work

<!-- principles: explain-the-number -->
- `explain-the-number`: Before you measure, know what result would change the decision and how big the noise is. Before you trust a number, name what limits it from a profile, and rule out errors, skipped or cached work, an untuned side and noise. Report the run count, spread and limiter with it. For an eval, check that every run did the task, the gap holds across trials and the scenario matters.
<!-- /principles -->
