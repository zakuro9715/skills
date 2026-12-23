---
name: fix-review-comments
description: Evaluate and address GitHub pull request review feedback one finding at a time, with user approval before each fix and before proceeding after a fix. Use when asked to triage or fix existing PR review comments interactively.
---

# Fix PR Review Comments

Use Japanese for user-facing messages and English for documentation, code comments, and proposed commit messages.

## Load review feedback

Use the supplied PR URL or number. If omitted, identify the PR for the current branch with `gh pr view`. Ask for the PR URL if the target is ambiguous or unavailable.

Read submitted review bodies and inline review threads, including resolution status, replies, and GitHub permalinks. Prefer the GitHub connector's review and review-thread listing tools. If unavailable or incomplete, use `gh api graphql` and paginate the review and thread connections and any truncated replies. Report any scope you could not retrieve and retry or ask for access before declaring the review complete.

Build a queue of unresolved inline threads and concrete findings in submitted review bodies. Read thread replies for context. Split independent findings in a review body into separate items and merge duplicates across reviews and threads. Use the original inline comment permalink for a thread and the submitted review permalink for a finding in its body. Retain the URL with each item throughout the workflow.

## Process one finding at a time

1. Check the finding against the current code, PR diff, and relevant tests. Account for changes since the review. Present its summary, evidence, recommendation to fix or skip, and source URL. Wait for the user's explicit decision on this item before editing or presenting the next finding.
2. If the user chooses to skip, record the outcome and move to the next item. If the user chooses to fix, verify that the local checkout corresponds to the PR and can be edited without overwriting existing work. Apply the focused change and run relevant checks. If blocked or validation fails, explain what happened and keep the item active.
3. Present the change and validation results, then show the proposed commit message in a fenced code block using this template. Replace `commit message` with a one-line English summary and `$url` with the original review comment or review permalink.

   ```text
   commit message
   $url
   ```

   Wait for explicit approval of the result before moving to the next item. If the user requests adjustments, keep working on the same item and present the updated result for approval.

Treat approval as permission to advance the workflow. Creating a commit, pushing, posting a GitHub reply, or resolving a thread requires separate explicit authorization.

After processing the queue, summarize the fixed and skipped findings. If the queue is empty after a successful fetch, report that there are no findings in scope.
