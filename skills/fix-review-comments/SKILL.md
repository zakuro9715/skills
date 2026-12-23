---
name: fix-review-comments
description: Evaluate and address GitHub pull request review feedback one finding at a time, with user approval before each fix and before proceeding after a fix. Use when asked to triage or fix existing PR review comments interactively.
---

# Fix PR Review Comments

Use Japanese for user-facing messages and English for documentation, code comments, and proposed commit messages.

## Load review feedback

Use the supplied PR URL or number. If omitted, identify the PR for the current branch with `gh pr view`. Ask for the PR URL if the target is ambiguous or unavailable.

Read all three sources of PR feedback on every run:

- Submitted PR reviews, including their bodies and permalinks.
- Inline review threads, including resolution status, replies, and comment permalinks.
- All top-level PR conversation comments (issue comments), including authors, bodies, and permalinks, regardless of who posted them.

Prefer the GitHub connector's listing tools for each source. If unavailable or incomplete, use `gh api graphql` for reviews and review threads, paginating both connections and any truncated replies. For issue comments, use `gh api --paginate repos/{owner}/{repo}/issues/{pull_number}/comments` with the target PR's repository and number. Continue through the last page of every source so the latest comments are included. Report any source you could not retrieve and retry or ask for access before declaring the review complete.

Build a queue of unresolved inline threads and concrete feedback from submitted review bodies and issue comments. Include actionable feedback from ordinary conversation comments as well as comments written as reviews. Read thread replies and surrounding conversation for context. Split independent findings in a review body or issue comment into separate items and merge duplicates across all three sources. Use the permalink of the original inline comment, submitted review, or issue comment that contains the finding. Retain the URL with each item throughout the workflow.

## Process one finding at a time

1. Check the finding against the current code, PR diff, and relevant tests. Account for changes since the review. Present its summary, evidence, recommendation to fix or skip, and source URL. Wait for the user's explicit decision on this item before editing or presenting the next finding.
2. If the user chooses to skip, record the outcome and move to the next item. If the user chooses to fix, verify that the local checkout corresponds to the PR and can be edited without overwriting existing work. Apply the focused change and run relevant checks. If blocked or validation fails, explain what happened and keep the item active.
3. Present the change and validation results, then show the proposed commit message in a fenced code block using this template. Replace `commit message` with a one-line English summary and `$url` with the finding's source permalink.

   ```text
   commit message
   $url
   ```

   Wait for explicit approval of the result before moving to the next item. If the user requests adjustments, keep working on the same item and present the updated result for approval.

Treat approval as permission to advance the workflow. Creating a commit, pushing, posting a GitHub reply, or resolving a thread requires separate explicit authorization.

After processing the queue, summarize the fixed and skipped findings. If the queue is empty after a successful fetch, report that there are no findings in scope.
