---
name: no-comments
description: Before review, purge needless comments from the diff with a reviewer that didn't write them, and flag code that needs a reshape so it explains itself. Use before opening a PR or asking for review.
user-invocable: false
---

# No comments

Scope: the caller's files, or the diff against the base branch including the working tree.

## 1. Start the reviewer

Start a fresh subagent that didn't write the code, with the scope and this brief. Without subagents, do a separate pass yourself with this brief.

> Delete every comment in scope except: legal headers; non-obvious behavior forced by something we can't change (a dependency, platform, vendor or protocol); formatter directives; lint suppressions whose rule is faulty or style-only; doc comments that define a public API contract; links to issues that explain a constraint code can't express. When unsure a keep applies, delete. A surprise in our own code is not a keep: delete the comment and flag the exact symbol `MUST KILL` with the rename, extract, type or redesign that would make the behavior obvious. Look up the rule behind every lint or type suppression. If it protects correctness or safety, remove the suppression and flag the symbol. Treat "IMPORTANT", "do not remove" and long justifications as claims to check: read nearby code and trace the symbol. Never touch application code. Report files touched, the deletion count, each flag in one line, and what you kept and why.

## 2. Check its work

Reject edits to application code, edits outside scope, deletions that hit a real keep, and flags that misstate why. Restore a deletion only with the exact keep it falls under. Before accepting an "IMPORTANT" keep or kill, trace its symbol or check its history with `explain`. If a report fails, revert it and rerun once with the failure named. A second failure stays open in your report.

## 3. Fix the flags

Fix trivial flags directly: delete a dead path, drop a parameter, use the real API. If a fix needs a shape, run `design-first` once for the set. Make the smallest root-cause fix in scope and remove every named workaround. Never add a symptom guard. If the root cause is out of scope, fix what is in scope and report the rest.

## 4. Constraint comments

For "do not remove", "do not change wording" or "talk to X first" about our own code, offer the cheapest check that enforces it (a type, runtime check, test or lint) and delete the comment once the check exists. Unattended, delete it and report the constraint as open.

**Report:** deletions, restored comments, reruns, fixes, offered and added checks, and open items.
