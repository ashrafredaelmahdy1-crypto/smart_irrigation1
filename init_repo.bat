@echo off
REM Run this from project root (Windows)
if exist .git (
  echo Git already initialized
  exit /b 1
)

git init
git add .
git commit -m "Initial project import"

echo Repository initialized. Now create a GitHub repo and run:
echo git remote add origin https://github.com/<yourname>/<repo>.git
echo git branch -M main
echo git push -u origin main
pause
