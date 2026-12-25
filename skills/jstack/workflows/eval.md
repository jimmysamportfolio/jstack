# Eval

You own the experiment. Plan, blind, run, synthesize.

Blinding rules:
- No word like eval, test, judge, rubric, score, compare, benchmark or candidate in any folder, file or prompt a candidate sees.
- The candidate prompt reads like a real user request. State the goal, not the experiment.
- Don't ask candidates which skills or principles they used. Grade from the code and the transcript.
- Don't tell a candidate other candidates exist.
- The judge sees outputs by neutral labels, never by which variant or model made them. When comparing two variants, one judge scores both sets in one pass on one scale.

Steps:
1. Name the variant under test and what success looks like. Write a 3 to 6 point rubric for the judge only.
2. Set up one clean working folder per candidate with the variant in place and the context a real task would have.
3. Write one organic prompt.
4. Start N candidates in parallel on the same prompt, each in its own folder (`delegate`'s fanout).
5. Start one blinded judge with the rubric.
6. Check what each candidate actually read from its transcript, not its self-report. Read only this workspace's transcripts.
7. Read every output yourself and compare with the judge. Disagreement means bias or a vague rubric.

**Reply:** the variant, rubric, per-candidate notes, the judge's verdict, your synthesis, and whether to promote the variant.

## Principles for this work

<!-- principles: explain-the-number -->
- `explain-the-number`: Before you measure, write down the decision, the result that would change it and the noise floor. Before you trust a number, name what limits it from a profile, and rule out errors, skipped or cached work, an untuned side and noise. Report the run count, spread and limiter with it. For performance, load `measure`. For an eval, check that every run did the task, the gap holds across trials and the scenario matters.
<!-- /principles -->
