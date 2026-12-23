---
name: commit
description: Stage and commit changes in the current Git directory when the user invokes /commit or asks to commit.
---

Commit on the current branch. Do not create or switch branches as part of this workflow.

Use the commit message supplied with `/commit`. If no message is supplied, inspect the staged, unstaged, and untracked changes that the command will commit, then write a one-line message following the repository's conventions.

Show the exact command with the proposed commit message and ask the user to confirm. Wait for explicit approval before running either part of the command. Invoking `/commit` does not count as confirmation.

Run the following as a single shell command in the current working directory. Replace the placeholder with the message, using shell-safe quoting as needed.

```sh
git add . && git commit -m "<message>"
```

Run the command directly. Do not add co-author trailers, extra flags, or wrappers.
