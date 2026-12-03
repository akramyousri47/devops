#!/usr/bin/env bash
set -eu
src=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
echo "Workspace: $work"
cd "$work"
git init -b master HelloGit
cd HelloGit
git config user.name "$(git config user.name || echo 'Demo Git')"
git config user.email "$(git config user.email || echo 'demo@example.invalid')"
git status
printf 'Hi Git, I’m using you\n' > README.txt
git status
git add README.txt
git status
git rm --cached README.txt
touch secondfile.txt index.html
git add secondfile.txt
git rm --cached secondfile.txt
git add *.txt
git status
git add .
git commit -m 'Initial commit'
echo 'Readme file was changed.' >> README.txt
git status
git add .
git commit -m 'Readme file was changed'
echo 'debug software' > log.txt
mkdir Build
echo 'configuration' > Build/conf.txt
git status
cp "$src/HelloGit/.gitignore" .
git status --ignored
git add .gitignore
git commit -m 'changed'
git branch firstBranch
git checkout firstBranch
cp "$src/HelloGit/Secondhtlmfile.html" .
echo '<h1>Hello Git !</h1><p>Modification de firstBranch.</p>' > index.html
git add .
git commit -m 'from branch'
git checkout master
ls
git checkout firstBranch
ls
git checkout master
git merge --no-ff firstBranch -m 'Merge firstBranch'
git init --bare -b master "$work/remote.git"
git remote add origin "$work/remote.git"
git remote -v
git push -u origin master
git push origin firstBranch
git mv README.txt README.md
cp "$src/HelloGit/README.md" .
git add .
git commit -m 'Convert README to Markdown'
git push
git clone "$work/remote.git" "$work/clone"
cp "$src/HelloGit/index.html" .
git add index.html
git commit -m 'Simulate remote HTML edit'
git push
cd "$work/clone"
git pull
git pull
git log --oneline --graph --all
git log -- index.html
git status
