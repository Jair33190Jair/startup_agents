---
owner: kai
description: Send my changes to GitHub as a pull request. For people who don't use the terminal. Never touches main.
argument-hint: "[short note on what changed]"
---

Send the changes in the current project repo for review. Plain words only:
the user never needs to see a git term.

## Execute

1. Run `git status`. Nothing changed: say "Nothing to send." Stop.
2. Stop and ask before sending anything that looks like real client data,
   a secret, or a file the user did not touch (`maindi_private`, `.env`,
   keys, a client's invoice or profile).
3. On `main`: create the branch `<yy-mm-dd>-<two-word-slug>` from the
   changes. On any other branch: stay on it.
4. Commit all changes. The message is one line: what changed and why,
   from `$ARGUMENTS` when given.
5. Push the branch. If pre-commit fails, fix once and retry. If it still
   fails, explain the problem in one sentence and stop.
6. Open a pull request with `gh pr create`: a short title and two lines of
   body. An open pull request for this branch already: the push updated it.
7. Reply with the pull request link and one line: "Jair reviews and
   merges it."

## Never

- Push to `main`, force-push, or rewrite history.
- Merge the pull request. Jair does.
