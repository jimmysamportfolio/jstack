---
name: no-comments
description: Before review, purge needless comments from the diff and flag code that needs a reshape so it explains itself. Use before opening a PR or asking for review.
user-invocable: false
---

# No comments

Scope: the caller's files, or the diff against the base branch including the working tree. Add the comments outside the diff that sit in a function you changed or name a symbol you renamed, removed or changed: a behavior change can make them false.

Go over the scope once yourself, for comments only. You wrote many of them, so expect to want to keep too many. Ask one thing of each: does it tell the reader something the code can't? A dependency's quirk does, and so do a public API's contract, a license, a formatter directive, the link that explains a constraint, or what a code or a time means. Delete the ones that repeat the code or argue for it. When you can't tell and the comment guards something (a cap, a lock, an idempotency key, an error swallowed on purpose, a tenant or auth boundary, a contract with another repo, a header the repo's rules require), keep it. Otherwise delete. Every comment you keep or rewrite must be true of the code as it now is, so check its claim against the line it describes.

Two kinds need more than a yes or no:

- **It explains a surprise in our own code.** Fix the code instead: rename it, extract it or give it a type. Report what is too big for this change.
- **It warns or insists,** such as "IMPORTANT", "do not remove", a long justification, or a lint or type suppression. Treat it as a claim. Read the nearby code, trace the symbol, or check its history with `explain`. If the constraint is real, offer the cheapest check that enforces it (a type, a runtime check, a test, a lint) and delete the comment once the check exists. Until then, keep it and report it. If a suppressed rule protects correctness or safety, remove the suppression and fix the code, unless a person approved the exception.

Then read the diff of your pass. Undo any edit outside the scope, or to code that isn't one of the fixes above.

**Report** only what a reviewer needs to know, such as a check you offer or code that still confuses.
