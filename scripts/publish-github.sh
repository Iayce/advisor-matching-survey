#!/usr/bin/env bash
# Create public GitHub repo and push (run after: gh auth login)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if ! gh auth status -h github.com >/dev/null 2>&1; then
  echo "GitHub CLI 未登录。请先运行: gh auth login -h github.com"
  exit 1
fi

if git remote get-url origin >/dev/null 2>&1; then
  echo "remote origin 已存在: $(git remote get-url origin)"
else
  gh repo create Iayce/advisor-matching-survey \
    --public \
    --source=. \
    --remote=origin \
    --description "Agent skill: source-grounded graduate advisor matching survey reports (导师匹配调查汇报)"
fi

git push -u origin main
echo "Done: https://github.com/Iayce/advisor-matching-survey"
