---
owner: kai
description: Get the latest version of the project and the agents, on main. Use when the user says "pull" or "get the latest".
---

Update the current project repo and `~/.claude` to the latest merged
version. Plain words only: the user never needs to see a git term.

## Execute

1. For the current project repo and then `~/.claude`, check the status and
   current branch. Switch to `main` if necessary; if Git refuses, stop and
   explain what needs attention. Never delete the branch left behind.
2. In each repo, run `git pull --no-rebase`. Keep local edits and commits;
   Git merges diverged commits when possible. If the pull fails or a merge
   has conflicts, stop and identify the repo and files needing attention.
   Leave any conflicted merge in place for review.
3. Report the result for both repos and summarize incoming commits, or say
   "Already up to date." Do not push.

## Never

- Discard, stash, or overwrite the user's changes, or resolve conflicts
  without the user. Do not report a repo as updated if it was not reached.
