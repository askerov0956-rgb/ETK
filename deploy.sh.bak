#!/bin/bash
set -e
cd "$(dirname "$0")"

git add -A
if git diff --cached --quiet; then
  echo "Изменений нет, коммит пропускаю"
else
  git commit -m "update $(date +%Y-%m-%d_%H:%M)"
fi
git push origin main

firebase deploy
