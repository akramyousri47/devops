#!/usr/bin/env bash
set -eu
src=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
echo "Workspace: $work"
git init --bare -b master "$work/azure-simulation.git"
git clone "$work/azure-simulation.git" "$work/MyAgileProject"
cd "$work/MyAgileProject"
git config user.name "$(git config user.name || echo 'Demo Git')"
git config user.email "$(git config user.email || echo 'demo@example.invalid')"
cp "$src/projet/README.md" "$src/projet/.gitignore" "$src/projet/Test.txt" .
mkdir MyConsole
cp "$src/projet/MyConsole/MyConsole.csproj" MyConsole/
printf 'using System;\nConsole.WriteLine("Hello world!");\nConsole.WriteLine("Help");\n' > MyConsole/Program.cs
git add .
git commit -m 'Initial console project'
git push -u origin master
git switch -c develop
cp "$src/projet/develop.txt" .
git add .
git commit -m 'Add develop file'
git push -u origin develop
git switch -c feature/login
cp "$src/projet/login.txt" .
git add .
git commit -m 'Add login feature'
git push -u origin feature/login
git switch develop
git merge --no-ff feature/login -m 'Merge login'
git push
git switch -c feature/addhelp
printf 'using System;\nConsole.WriteLine("Hello world!");\nConsole.WriteLine("Usage: app_name [options]");\n' > MyConsole/Program.cs
git add .
git commit -m 'Add help documentation'
git push -u origin feature/addhelp
printf 'using System;\nConsole.WriteLine("Hello world!");\nConsole.WriteLine("Usage: app_name [options] required");\n' > MyConsole/Program.cs
git add .
git commit -m 'Refine help documentation'
git push
git switch develop
printf 'using System;\nConsole.WriteLine("Hello world!");\nConsole.WriteLine("Help: developer version");\n' > MyConsole/Program.cs
git add .
git commit -m 'Independent help edit'
if git merge --no-ff feature/addhelp; then echo 'Expected conflict did not occur'; exit 1; fi
git status
cat MyConsole/Program.cs
cp "$src/projet/MyConsole/Program.cs" MyConsole/
git add MyConsole/Program.cs
git commit -m 'Resolve help merge conflict'
git push
git switch -c feature/addhelp-review
printf '\nReview: help documentation.\n' >> README.md
git add README.md
git commit -m 'Prepare documentation review'
git push -u origin feature/addhelp-review
git switch develop
git log --oneline --graph --all
git status
echo 'Local simulation complete; create the real pull request on Azure.'
