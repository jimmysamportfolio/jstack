# Self-review before the PR

Review bots and the people after them keep finding the same misses. Look for them in your own diff first, before you open the PR and again before each later push. Each question below names something to grep for in the diff. Fix what you find, or say in the PR body why it's fine.

1. **Leftover mentions.** Run `scripts/stale-mentions.sh`. Every name the diff removed or renamed that still shows up somewhere (code, tests, mocks, docs, config, other comments) is a miss until you've read it.
2. **States the records can be in.** For each record or job the change touches, list its states: cancelled, revoked, expired, deleted, retried, half-done, an older row written before this change, a flag flipped mid-flight, an older build still running beside the new one. Say what the change does in each.
3. **Partial reads.** A query with a limit, a page or a cap returns part of the set. Grep for `limit`, `take`, `first`, `slice` and page sizes, and check that what consumes the result treats it as partial.
4. **Failure paths.** Grep for `catch`, `?? []`, `|| {}`, `?? null` and defaults. A failed read must not look like an empty result, and a failed write must not leave half its work behind.
5. **Races.** A read followed by a write with no condition, lock or unique key loses to a second writer. A lease or lock must cover all the work it guards.
6. **Picking one record.** Wherever the code picks the first, latest or best row, check the sort key, NULL ordering, ties and duplicates.
7. **Scope and exposure.** Every query on shared data filters by its tenant or owner. Input that reaches HTML, SQL, a shell or a log is escaped or left out. No personal data goes to logs.
8. **Interfaces.** UI handles loading, empty, failure, a switch of account or client, and a narrow screen. A changed signature, type or contract is updated in every caller, mock and spec (grep the name), and in any other repo that reads it.
9. **The repo's own rules.** Read the rules files that cover the paths you touched (an agent rules folder, a `docs` file, a `CONTRIBUTING`), and check the diff against them.
10. **True words.** Every comment you added or rewrote, and every line of the PR body, is true of this head. Check each absolute ("never", "every", "all"), number and "verified" against the line or the run behind it.
