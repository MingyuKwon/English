#!/usr/bin/env bash
# 로컬 변경이 있으면 자동으로 commit + push 한다. (Stop hook)
cd "${CLAUDE_PROJECT_DIR:-$(dirname "$0")/../..}" || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -q -m "Auto-sync: $(date '+%Y-%m-%d %H:%M')"
fi

# 원격보다 앞선 커밋이 있으면 push
if [ -n "$(git log origin/main..HEAD --oneline 2>/dev/null)" ]; then
  git push -q origin main
fi
