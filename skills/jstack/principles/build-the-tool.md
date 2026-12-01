# Build the tool

Apply to any non-trivial work.

Build the tool that does or proves the work (a codemod, script, generator or rerunnable check) instead of doing it by hand. The bar is triviality, not repetition. Skip it only for a couple of obvious edits.

- Do the first unit by hand, then build the tool and prove it by rerunning it on that unit. Make it safe to rerun.
- A deterministic tool beats fanning out to agents. When you do fan out, write the recipe, the check and the limits as one file the workers read and cannot edit.
- Applying this leaves a file in the diff. No script means you didn't apply it. Commit it when the work outlives the session.
- Build the smallest script that does the job, never a framework.
