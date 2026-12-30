# Review bot triage

## Verdicts

- **Fix.** A plausible correctness, security, privacy, data loss, auth, billing, migration, idempotency, race or shipped-behavior issue. Fix it in the lowest PR that owns the code, reply with the commit, resolve the thread.
- **Dismiss.** A run or the current code proves that no change is needed. The noisy patterns below are the usual ones. Reply with the disproof and resolve.
- **Ask.** A product call, or a security, auth, billing, data or migration finding whose fix isn't clearly right.

When in doubt, run something that settles it. Ask the user when a run can't.

## Never dismiss alone

Fix these or ask. Don't close one on your own judgment that it's noise.

- Security, privacy, auth, billing, data retention and permission findings.
- High severity findings.
- Migration, schema, idempotency, concurrency and cross-system findings.

## Known noisy patterns

- **Intentional visual change.** The PR makes the visual change explicit and the comment only restates that a shared default changed. Don't dismiss comments about focus, keyboard navigation, contrast, or a component API the PR didn't mean to change.
- **Used later in the stack.** The bot calls an export unused, and a PR higher in the stack uses it. Verify the use. Don't dismiss for public APIs or a PR outside a stack.
- **Temporary duplication.** The PR copies a little code to keep a new path beside an old one that is being deleted. Don't dismiss when the copy touches security, billing, data access or API behavior.
- **An invariant already covers it.** A shared component, framework contract or type already guarantees the concern, visibly. Don't dismiss when the invariant is assumed, depends on timing, or crosses async boundaries.
- **Owner's declared follow-up.** The owner says it is a known follow-up, the PR doesn't make it worse, and it isn't high risk. Not without owner input.
- **Self-withdrawn.** The comment or a later bot reply withdraws the finding, and you can check the rule locally.

## Check these by hand

- **Hand-rolled native browser behavior.** When a diff replaces native behavior (sticky, scroll targeting, hit testing) with a manual version, bot findings about event forwarding, masks and state timing have been real almost every time. Default to fix.
- **Contract test drift.** When a test pins doc text and the bot says they disagree, run the test on the PR head. Red confirms it. Green is your disproof.
- **Stale security finding.** A "missing check" finding while the exact check runs before the side effect at the head, typically added by a later commit. Verify the check covers the principal in question before dismissing.
- **Narrow error condition.** A request to widen a narrow error condition (a specific errno or status) into a catch-all. Keep it narrow when the narrowness separates "dependency missing" from "operation failed". Widen it only for a missed case in the same category.
