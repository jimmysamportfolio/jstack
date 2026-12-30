# Cleanup

Free disk: worktrees, simulators, caches. This workflow deletes user state with no code review to catch a slip, so the gates below are the review.

1. Record `df -h /`. List worktrees from `git worktree list`, never from typed paths. For each, note size, age, merged state against the right base, uncommitted changes and PR state.
2. The pinned and active sessions win over any heuristic. Get that set from the user or the session list and cross-check every candidate. A worktree an active session uses is in use even if its name never shows up.
3. Pause on irreversible loss. Uncommitted tracked edits need the user's decision after you show the diff. An untracked file may be the only copy, so drop what a command can rebuild and ask about the rest. Clean, merged and unused worktrees go ahead.
4. Remove each confirmed worktree with `git worktree remove --force <path>`. If the folder survives on ignored build output, delete it, then `git worktree prune`. Branches survive, so no commits are lost.
5. Next-biggest wins: simulator clones and old runtimes (`xcrun simctl delete unavailable`, `xcrun simctl runtime list`), Xcode DerivedData, package caches. Clear only caches the user has not said to keep.
6. Record `df -h /` again and re-list.

**Reply:** disk before and after, the worktrees removed, and a one-line reason for each one kept.
