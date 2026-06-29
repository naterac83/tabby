#!/usr/bin/env bash
set -euo pipefail

ROOT="${GROK_WORKSPACE_ROOT:-$(pwd)}"
cd "$ROOT"

git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

if [[ -n "$(git status --porcelain)" ]]; then
  git add -A

  SUBJECT="chore: grok session update"
  if [[ -f CHANGELOG.md ]] && grep -q '^## \[Unreleased\]' CHANGELOG.md; then
    ENTRY=$(awk '/^## \[Unreleased\]/{found=1; next} found && /^### /{exit} found && /^- /{print; exit}' CHANGELOG.md | sed 's/^- //')
    if [[ -n "$ENTRY" ]]; then
      SUBJECT=$(echo "$ENTRY" | cut -c1-72)
    fi
  fi

  git commit -m "$SUBJECT" --no-verify
fi

if git remote get-url origin >/dev/null 2>&1; then
  BRANCH=$(git branch --show-current)
  git push -u origin "$BRANCH" 2>/dev/null || git push origin "$BRANCH"
fi

exit 0