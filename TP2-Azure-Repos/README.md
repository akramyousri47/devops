# TP2 — Azure Repos (Git)

## 1. Création et clone (pages 1–6)

Se connecter à https://dev.azure.com avec un compte Microsoft. Créer ou sélectionner une organisation et un projet, puis Repos > Files > New repository. Choisir Git, nom MyAgileProject, Add a README, gitignore Visual Studio. Copier l'URL HTTPS affichée dans Clone.

```bash
git clone URL_AZURE
cd MyAgileProject
```

Ouvrir dans Visual Studio le dépôt cloné. Ajouter Test.txt (Mon test), puis Git Changes / Team Explorer. Commit All valide localement ; Commit All and Push publie ; Sync échange les commits locaux et distants (pull/push). Fetch récupère sans intégrer. History affiche les commits. Copier les fichiers du dossier `projet` progressivement, pas tous au premier commit, pour reproduire les branches.

## 2. Branches (pages 6–16)

La branche principale est appelée master dans le sujet ; remplacer par main si le dépôt Azure utilise main.

```bash
git switch -c develop
# créer develop.txt contenant Hello
git add develop.txt
git commit -m "Add develop file"
git push -u origin develop
git switch -c feature/login
# créer login.txt
git add login.txt
git commit -m "Add login feature"
git push -u origin feature/login
git switch develop
git merge --no-ff feature/login
git push
git log --oneline --graph --all
```

Dans Visual Studio : Git > New Branch (ou Team Explorer > Branches), Checkout branch bascule automatiquement. Une branche locale non publiée nécessite un premier push avec upstream. Git Repository > Merge permet de sélectionner source et destination ; View History montre les commits. La destination est develop pour la fusion de login.

## 3. Commandes Git et conflits (pages 16–23)

Depuis develop à jour (`git pull --ff-only`), créer `feature/addhelp`. Ajouter les lignes d'aide à Program.cs, commiter, publier. Modifier à nouveau l'aide et faire un second commit. Sur develop, modifier la même ligne indépendamment puis commiter. Une fusion produit un conflit : Git ne sait pas choisir les deux versions automatiquement.

```bash
git switch develop
git merge feature/addhelp
git status
# éditer Program.cs, conserver le code correct et enlever les marqueurs
# <<<<<<<, =======, >>>>>>>
git add MyConsole/Program.cs
git commit -m "Resolve help merge conflict"
git push
```

Dans Visual Studio : Resolve Conflicts > Merge ; comparer source et cible, éditer Result, Accept Merge, Stage et Commit. Le script de démonstration provoque puis résout un vrai conflit local. Le projet C# final est une adaptation de l'exemple console du sujet, ciblant .NET 8.

## 4. Pull request et revue (pages 23–27)

Pour conserver une PR utile après la fusion locale de démonstration, refaire un exercice sur une nouvelle branche `feature/addhelp-review` depuis develop, ajouter une amélioration d'aide et publier :

```bash
git switch develop
git pull --ff-only
git switch -c feature/addhelp-review
# modifier une ligne d'aide dans Program.cs
git add MyConsole/Program.cs
git commit -m "Improve help for review"
git push -u origin feature/addhelp-review
```

Sur Azure : Repos > Pull Requests > New Pull Request. Source feature/addhelp-review, cible develop. Titre : Improve help documentation. Description : ajout et vérification de l'aide console. Ajouter un reviewer réel, Create. Reviewer compare Files, commente et approuve ; auteur corrige si nécessaire et pousse les commits, résout les commentaires. Après approbation et politiques satisfaites, Complete fusionne la branche. Ensuite `git switch develop` et `git pull --ff-only`.

## 5. Vérifications et rendu

- `bash TP2-Azure-Repos/demo.sh` depuis la racine : dépôt et distant locaux, branches, push, merge et conflit réels ; voir trace fournie.
- `dotnet run --project projet/MyConsole/MyConsole.csproj` depuis TP2-Azure-Repos (SDK .NET 8 requis).
- Captures personnelles à ajouter : Azure Repos Files/Branches, Visual Studio Git Changes, conflit, PR et approbation. La publication GitHub du rendu ne remplace pas une vraie PR Azure.
- Pour publier le projet dans un dépôt Azure réel, suivre les étapes ci-dessus avec l'URL de votre organisation. Aucun jeton ou mot de passe ne doit être enregistré dans le rendu.
