---
name: formal-verify
description: Prove a property tests rarely reach, such as a race, a retry, a state machine or an invariant, with a model checker or verifier, and leave a project-local skill that rechecks it. Also brings an existing verification back in line after the code changes. Use for "model-check this race", "prove this invariant", "can this ever double-deliver", or after merges that touched verified code.
user-invocable: false
---

# Formal verify

A test checks the cases someone thought of. Formal verification checks every case in a stated scope: every step order in a model, every input up to a bound, or every input. Two modes: create and maintain.

## create

1. **Choose the target from the code.** A promise the code makes, where a break hurts users and tests rarely reach the breaking case. Pick the strongest target, not the easiest. Start where the user pointed.
2. **Let the question pick the tool.** Bad step orders suit a model checker over a small model of the design. TLA+ is the default. Whether the code holds for every input (memory safety, overflow, a data-structure invariant) suits a verifier that runs on the code. With no verifier for the language, test the real code with generated inputs. Prefer tools the repo's developers can install. Say why you chose it.
3. **Make it good.**
   - True to the code: every part points at code a reviewer can open, and one atomic step in the code is one step in the model.
   - Able to fail: show each property failing on a broken variant, such as a removed check or a reordered step.
   - Findings stay findings: if the current code breaks the property, report the counterexample in the code's terms. Never weaken the property or model until it passes.
   - Honest about scope: the bounds and assumptions, and what is left out.
   - Readable: the property and the harm in one plain sentence each, and a counterexample as a short list of steps in the code's words.
   - Cheap to rerun: one command, a pinned tool version.
   - Tracked: record which files and functions each check covers and the commit it was last confirmed against.
4. **Write the project-local verify skill** with frontmatter, the coverage record, the sync commit, the exact command, and how to tell a real bug from a modeling error. For a TLA+ model, draw the states as a Mermaid statechart and give the shortest path to each broken invariant in plain words.
5. **Prove it.** Follow the new skill on a scratch change that breaks the property. It must catch the break. Drop the scratch change and confirm the check is back where it started.

## maintain

Give each check one outcome: in sync, updated, bug, or blocked. Edit only the verification, never product code, unless the user asks.

1. Find each check, its property, covered code, bounds, command and sync commit.
2. Run it as is and record the result. A pass only means the old description still holds.
3. Read every change to covered code since the sync commit, including renamed, moved and new code that touches the guarded state. Sort each change: no effect, the model no longer matches the code, the promise changed on purpose (cite the evidence), or the promise may be broken.
4. Update the model from the code, not from the result. Change a property only for a promise that changed on purpose.
5. Rerun. On a pass, break the new code the way the property guards against and confirm the check catches it. On a failure, replay the counterexample against the real code. A step that can't happen means the model is wrong. If every step can happen, it is a bug: name the commit that introduced it.
6. Update the coverage record and move the sync commit, except for blocked checks.

Report each check's outcome, what changed and why, and each bug as steps, harm and commit. Keep verification updates in their own change, separate from any product fix.
