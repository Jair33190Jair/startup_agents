---
owner: kai
description: Commit my changes and send them to GitHub in one step, on main. Use when the user says "push my changes" or "send my changes".
argument-hint: "[short note on what changed]"
---

Commit and push the changes in the current project repo, straight to the
current branch. Plain words only: the user never needs to see a git term.

## Execute

1. Run `git status`. Nothing changed: say "Nothing to send." Stop.
2. Stop and ask before sending anything that looks like real client data,
   a secret, or a file the user did not touch (`maindi_private`, `.env`,
   keys, a client's invoice or profile).
3. Owner check: if `.github/CODEOWNERS` exists, match each changed file
   against it. A file owned by someone other than the user's GitHub login
   (`gh api user --jq .login`): send nothing, list those files and say
   "These belong to Jair. Ask him, or say 'skip those' and I send the
   rest." On "skip those", leave them uncommitted.
4. Commit all changes. The message is one line: what changed and why,
   from `$ARGUMENTS` when given. Separate kinds of change with ` + `, e.g.
   `setup: extension list + mac fixes`.
5. Push. If pre-commit fails, fix once and retry. If it still fails,
   explain the problem in one sentence and stop.
6. If the push is rejected because others pushed first, run
   `git pull --rebase` once and push again. A conflict: explain it in
   one sentence and stop.
7. Reply in one line: what was sent.

## Never

- Create a branch or a pull request.
- Force-push or rewrite history.
