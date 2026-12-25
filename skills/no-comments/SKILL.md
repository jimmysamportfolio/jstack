---
name: no-comments
description: Before review, purge needless comments from the diff and flag code that needs a reshape so it explains itself. Use before opening a PR or asking for review.
user-invocable: false
---

# No comments

Scope: the caller's files, or the diff against the base branch including the working tree.

## 1. Purge

Make one pass over the scope yourself, for comments only. You wrote many of them, so expect to want to keep too many.

Delete every comment in scope except: legal headers; non-obvious behavior forced by something we can't change (a dependency, platform, vendor or protocol); formatter directives; lint suppressions whose rule is faulty or style-only; doc comments that define a public API contract; links to issues that explain a constraint code can't express. When unsure a keep applies, delete. A surprise in our own code is not a keep: delete the comment and flag the exact symbol `MUST KILL` with the rename, extract, type or redesign that would make the behavior obvious. Look up the rule behind every lint or type suppression. If it protects correctness or safety, remove the suppression and flag the symbol. Treat "IMPORTANT", "do not remove" and long justifications as claims to check: read nearby code and trace the symbol. Never touch application code in this pass.

## 2. Check the pass

Read the diff of the pass. Undo any edit to application code or outside the scope. Restore a deletion only when you can name the exact keep it falls under. Before you keep or kill an "IMPORTANT" comment, trace its symbol or check its history with `explain`.

## 3. Fix the flags

Fix trivial flags directly: delete a dead path, drop a parameter, use the real API. If a fix needs a shape, run `design-first` once for the set. Make the smallest root-cause fix in scope and remove every named workaround. Never add a symptom guard. If the root cause is out of scope, fix what is in scope and report the rest.

## 4. Constraint comments

For "do not remove", "do not change wording" or "talk to X first" about our own code, offer the cheapest check that enforces it (a type, runtime check, test or lint) and delete the comment once the check exists. Unattended, delete it and report the constraint as open.

**Report:** the deletion count, what you kept and why, fixes, offered and added checks, and open items.
