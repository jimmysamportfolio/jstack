---
name: verify-app
description: Create or refresh a repo's own "drive the real app" skill, so agents can launch the app, use a feature the way a user does, and capture proof. Use when a repo has no scripted way to prove UI, CLI or service behavior, or when its verify skill or feature map has drifted from the app.
user-invocable: false
---

# Verify app

Two modes. create writes a project-local `verify-<app>` skill. maintain keeps an existing one honest. Write for an agent that reads it cold, mid-task, and has never seen the app.

## create

1. **Learn the repo, not the user.** Answer from the code, and ask only what you can't observe. Surface: what a user touches (web UI, CLI, desktop app, API). Run: the repo's own dev command, ports, env, seed data, auth. Drive: existing harnesses first (Playwright, expect scripts, curl-able endpoints), then a generic recipe (a browser for web, a terminal session for CLI, HTTP for services). Observe: screenshots, transcripts, responses, logs, exit codes, database state. Isolate: can two instances run side by side? If the checkout doesn't build or start, fix that or report it first.
2. **Write the skill** in the repo's skills folder as `verify-<app>/SKILL.md`, with frontmatter (`name`, and a `description` naming the app, the surface and when to use it). Cover these where the app has them, from what you found, with no placeholders:
   - **Launch:** the exact command, how to tell it's ready (usable, not merely answering), and teardown.
   - **Doctor:** one read-only check that the instance is worth driving: process up, right build, port ours, auth valid.
   - **Drive:** real selectors and commands from this repo. Prefer stable handles (labels, data attributes, prompt strings, routes) over coordinates.
   - **Evidence:** what to capture and where. Use the real user path, not test-only setters. Capture the action and the resulting state, and check side effects. Verify what a dry-run mode really skips.
   - **Cleanup:** tear down what the run started, by PID, never by process name. Proof survives cleanup.
   - **Helpers:** scripts are executable and their invocation is shown.
3. **Add a feature map** in `features/` once there is more than one feature worth driving: an index, and a file for each that says how to reach it, how to drive it, and what trips people up. Never weaken a journey to make it pass.
4. **Prove it.** Follow the skill end to end once: launch, doctor, drive one feature, capture evidence, clean up, confirm the evidence still exists. A skill never run is a draft.

## maintain

Outcome is clean (no PR), changed (one PR of proven fixes) or blocked (say what blocked it). Edit only the verify skill's own folder, never product code. Broken product behavior goes in the report, not the docs.

1. Fix the feature map index: missing, extra or dead entries.
2. Check each feature file against the source, with read-only subagents when there are many. Flag drift with citations, and come back with a live recipe for each.
3. Merge the recipes. Check recent changes for user-facing features missing from the map, with a source path for each.
4. Drive what changed live, even when the source looks clean, and say what you didn't drive. Run doctor before the first drive and after any failure. Keep evidence through every cleanup. Fix skill drift and retry once.
5. Sort findings: wrong description is drift (fix it), a working feature the harness can't drive is a harness gap (fix it), broken behavior is a product bug (report it).
