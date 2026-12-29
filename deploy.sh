#!/bin/bash
set -e
cd "$(dirname "$0")"

# В GitHub уходят только файлы из этого списка. Excel, логи и копии остаются на компьютере.
FILES="index.html privacy.html site.webmanifest favicon.ico favicon.svg favicon-32.png apple-touch-icon.png icon-192.png icon-512.png icon-maskable-512.png firebase.json .firebaserc .gitignore .github deploy.sh"

git reset -q
git rm -q --cached --ignore-unmatch deploy.sh.bak firebase.json.bak index.html.before-deploy
for f in $FILES; do
  if [ -e "$f" ]; then git add "$f"; fi
done

if git diff --cached --quiet; then
  echo "Изменений нет, коммит пропускаю"
else
  git commit -m "update $(date +%Y-%m-%d_%H:%M)"
fi
git push origin main

firebase deploy --only hosting
