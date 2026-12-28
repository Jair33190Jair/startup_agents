---
owner: kai
description: Get the latest version of the project and the agents, on main. Use when the user says "pull" or "get the latest".
---

Update the current project repo and `~/.claude` to the latest merged
version. Plain words only: the user never needs to see a git term.

## Execute

1. Run `git status` and check for unsent commits. Unsent changes: say
   "You have changes that are not sent yet. Run `/kai-push` first." Stop.
2. Switch to `main` and run `git pull --ff-only`. Delete the local branch
   you left if it is already merged.
3. Run `git -C ~/.claude pull --ff-only`.
4. Reply in one or two lines: what is new, from `git log --oneline` of the
   incoming commits, or "Already up to date."

## Never

- Discard, stash, or overwrite the user's changes. If a pull fails, say
  so in one sentence and stop.
