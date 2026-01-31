#!/bin/bash
# Run this from the project root to init git and create initial commit
if [ -d .git ]; then
  echo "Git already initialized"
  exit 1
fi

git init
git add .
git commit -m "Initial project import"

echo "Repository initialized. Now create a GitHub repo and run:"
echo "git remote add origin https://github.com/<yourname>/<repo>.git"
echo "git branch -M main"
echo "git push -u origin main"
