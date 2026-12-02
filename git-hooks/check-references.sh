#!/usr/bin/env bash
# Shared reference audit for Git hooks and /bob-fix-references.
set -euo pipefail

mode="${1:---cached}"
repo="${2:-$(git rev-parse --show-toplevel)}"

case "$mode" in
  --cached|--worktree) ;;
  *)
    echo "Usage: check-references.sh [--cached|--worktree] [repo]" >&2
    exit 2
    ;;
esac

cd "$repo"

if [[ "$mode" == "--cached" ]]; then
  rename_cmd=(git diff --cached --diff-filter=R --name-status)
  grep_base=(git grep --cached)
else
  rename_cmd=(git diff --diff-filter=R --name-status)
  grep_base=(git grep)
fi

renames=$("${rename_cmd[@]}" | awk '{print $2 "\t" $3}' | sort -u)

grep_cmd=("${grep_base[@]}" -l)
found_any=0

if [[ -n "$renames" ]]; then
  # Old paths that no longer exist, one fixed-string search for all of them:
  # per-rename `git grep` is minutes on a 1000+ file restructure.
  old_paths=$(while IFS=$'\t' read -r old_path _; do
    [[ -z "$(git ls-files -- "$old_path" "$old_path/*")" ]] && printf '%s\n' "$old_path"
  done <<< "$renames")

  # dev_tasks_closed.md is a dated record: old paths stay.
  # `file:matched_old_path` pairs, then the precise check only on those.
  pairs=$("${grep_base[@]}" -F -o -f <(printf '%s\n' "$old_paths") -- . ':!dev_tasks_closed.md' 2>/dev/null \
    | sort -u || true)

  while IFS=$'\t' read -r old_path new_path; do
    grep -qxF -- "$old_path" <<< "$old_paths" || continue
    # Skip hits where old_path is only the tail of a longer path (bare
    # `cheatsheet.md` inside `apps/cheat_sheets/cheatsheet.md`).
    pattern="(?<![A-Za-z0-9_-]/)(?<![A-Za-z0-9_-])$(printf '%s' "$old_path" | sed 's/[][\\.*^$+?(){}|\/-]/\\&/g')"
    hit_files=$(awk -v m="$old_path" '{ n = length(m) + 1; if (substr($0, length($0) - n + 1) == ":" m) print substr($0, 1, length($0) - n) }' <<< "$pairs")
    [[ -z "$hit_files" ]] && continue
    mapfile -t hit_files <<< "$hit_files"
    hits=$("${grep_cmd[@]}" -P -e "$pattern" -- "${hit_files[@]}" 2>/dev/null || true)
    if [[ -n "$hits" ]]; then
      if [[ $found_any -eq 0 ]]; then
        echo ""
        echo "  COMMIT BLOCKED — unresolved references after rename"
        echo ""
      fi
      found_any=1
      echo "  Renamed path: $old_path  →  $new_path"
      echo "  Stale references in:"
      while IFS= read -r hit; do
        echo "    $hit"
      done <<< "$hits"
      echo ""
    fi
  done <<< "$renames"
fi

if [[ $found_any -eq 1 ]]; then
  echo "  Fix with: /bob-fix-references"
  echo ""
  exit 1
fi

dead_refs=$(git ls-files \
  | grep -v 'dev_tasks_closed' \
  | xargs grep -hEo '~/.claude/[^`" ;,)]+' 2>/dev/null \
  | grep -vE '<|>|\[|\.\.\.' \
  | sort -u \
  | while read -r p; do
      [[ -e "${p/\~/$HOME}" ]] || echo "  $p"
    done || true)

if [[ -n "$dead_refs" ]]; then
  echo ""
  echo "  COMMIT BLOCKED — dead ~/.claude/ references found"
  echo ""
  echo "$dead_refs"
  echo ""
  echo "  Fix with: /bob-fix-references"
  echo ""
  exit 1
fi

echo "No dead references found."
