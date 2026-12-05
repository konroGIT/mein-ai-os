#!/bin/bash
cd "$HOME/mein-ai-os" || exit
git pull --rebase origin main 2>/dev/null
if [[ -n $(git status -s) ]]; then
  git add .
  git commit -m "Auto-Sync: $(date '+%Y-%m-%d %H:%M')"
  git push origin main 2>/dev/null
fi
