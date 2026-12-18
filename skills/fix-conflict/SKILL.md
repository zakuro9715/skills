---
name: fix-conflict
description: Resolve Git conflicts in a local checkout during a merge, rebase, cherry-pick, revert, or stash application. Use when asked to fix existing conflicts or resolve conflicts against a specified branch or commit.
---

# Fix Git Conflicts

## Identify the operation

Run `git status` and `git ls-files -u` to identify the operation, the unmerged paths, and existing changes. If an operation is already in progress, work within it. If the checkout has no conflicts and the user specified an operation and target, verify the target and check for local changes that the operation could affect before starting. Ask for the missing operation or target if it materially changes the result.

## Resolve the conflicted paths

Inspect the working copy, index stages, and relevant branch or commit diffs to understand the intent of each change. Use `git show :1:<path>`, `git show :2:<path>`, and `git show :3:<path>` where those stages exist. During a rebase, stage 2 is the rebased state so far and stage 3 is the commit being replayed. Identify the changes by their actual sources before choosing a side.

Preserve compatible changes and existing manual edits. For rename or delete conflicts, check references to the affected paths before deciding the final layout. For generated files, use the repository's existing generator once the inputs are resolved. Ask for a decision when incompatible behavior or binary versions cannot be resolved from the available context. Continue with independent conflicts while waiting.

## Verify and hand off

Review each resolved path and stage it explicitly with `git add -- <path>` or `git rm -- <path>`. Keep unrelated changes out of the resolution. If a conflicted path also contains unrelated edits that would be staged with the resolution, surface the overlap before staging that path.

Confirm that `git ls-files -u` is empty and run `git diff --cached --check`. Run focused tests or checks for the affected behavior. Report the operation, the decisions that affect behavior, the validation results, and any remaining work.

Leave the operation ready to continue by default. Continue it only when the user requested completion of the operation and repository instructions permit the resulting commit or history changes. If an authorized continuation stops on another conflict, repeat the workflow. Pushing requires separate authorization.
