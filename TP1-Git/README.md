# TP1 — Source Code Management : Git

Compte rendu / résultats attendus, selon les trois parties du sujet. Les résultats propres à Windows doivent être vérifiés sur le poste.

## Partie 1 — Git local (questions 1 à 59)

| Questions | Réponses et manipulations |
|---|---|
| 1–7 | Installer Git for Windows depuis https://git-scm.com/download/win. ReleaseNotes.html décrit les nouveautés, corrections et limitations. Git Bash fournit un shell Bash et des outils Unix, CMD utilise les commandes Windows. `git --version` affiche la version dans les deux consoles si Git est dans PATH. |
| 8–9 | `git config --list` liste les paramètres. `git config --get core.editor` donne l'éditeur configuré (sinon Git utilise son choix par défaut). `git config --system --list`, `git config --global --list`, `git config --local --list` affichent les trois niveaux ; sans action, les commandes du sujet affichent une erreur d'usage. |
| 10–14 | Le fichier système gitconfig n'a pas d'extension ; emplacement selon installation, souvent `C:/Program Files/Git/etc/gitconfig`. `git config --system --edit` l'ouvre. Le fichier utilisateur `~/.gitconfig` contient les préférences personnelles, `git config --global --edit` l'ouvre. `git config --list --show-origin` indique les sources. Le niveau local `.git/config` prévaut sur global puis système ; hors dépôt, `git config --local --edit` échoue. |
| 15–18 | `git config --global user.name "Votre nom"` et `git config --global user.email "Votre email"` définissent l'auteur des commits. Lire avec `git config --global user.name` et `git config --global user.email`. Ces entrées apparaissent dans la liste et `.gitconfig`. |
| 19–24 | Créer MyGitCMD et MyGitMW ; lancer `git init` dans chacun depuis CMD et Git Bash. Le dossier caché `.git` apparaît. Supprimer uniquement ces dossiers de test puis créer HelloGit et lancer `git init -b master`. |
| 25–29 | `git status` : aucun commit, arbre propre. `touch README.txt` crée un fichier vide ; `echo "Hi Git, I'm using you" > README.txt` écrit dedans. Status : untracked. `git add README.txt` indexe. `git rm --cached README.txt` retire de l'index sans supprimer le fichier. |
| 30–35 | `touch secondfile.txt index.html` ; status montre trois fichiers non suivis. `git add secondfile.txt`, puis `git rm --cached secondfile.txt` et `git add *.txt` : seuls les txt sont indexés. `git add .` indexe aussi HTML. |
| 36 | `git commit` ouvre l'éditeur. Sans message non commenté le commit est annulé, les fichiers restent indexés. Retaper et saisir un message valide : création du premier commit, status propre. |
| 37–40 | Modifier README.txt ; status indique modified non indexé. `git commit` seul ne valide pas cette modification. `git add .` puis `git commit -m "Readme file was changed"` : -m fixe le message directement ; status propre. |
| 41–45 | `.gitignore` définit les chemins ignorés. Créer log.txt avec debug software ; status le montre avant ajout de `log.txt` dans .gitignore. Respecter la casse du nom, contrairement à Log.txt dans le sujet. |
| 46–50 | `mkdir Build` : Git ne suit pas les dossiers vides. Créer Build/conf.txt : status voit Build. Ajouter `/Build/` à .gitignore : il disparaît du status. `git add .gitignore` puis `git commit -m "changed"`. |
| 51–56 | `git branch firstBranch` crée la branche sans changer de branche active. `git checkout firstBranch` bascule. Créer Secondhtlmfile.html et modifier index.html ; status montre nouveau et modifié. `git add .` puis `git commit -m "from branch"`. |
| 57–59 | `git checkout master` : le second HTML disparaît et index retrouve sa version initiale. Revenir sur firstBranch : les modifications reviennent. Pour fusionner réellement, revenir sur master puis `git merge firstBranch` (le sujet omet ce retour). Fast-forward possible ; `--no-ff` force un commit de fusion. |

## Partie 2 — GitHub (questions 1 à 34)

| Questions | Réponses / opérations |
|---|---|
| 1–4 | Se connecter à GitHub, créer un dépôt ; nom, description, visibilité, README, licence et gitignore sont les options principales. Utiliser un dépôt de test distinct pour rejouer le TP sans modifier le dépôt de rendu. |
| 5–10 | `git remote` est vide au départ. `git remote add origin URL` associe le distant ; `git remote -v` affiche URL fetch/push. `git push -u origin master` publie les commits et établit le suivi. Authentification via navigateur/Git Credential Manager ou jeton autorisé, pas mot de passe GitHub classique. Actualiser : fichiers visibles. |
| 11–12 | Code : fichiers et branches ; Issues : tâches ; Pull requests : revue/fusion ; Actions : automatisation ; Projects : organisation ; Wiki : documentation ; Security : sécurité ; Insights : statistiques ; Settings : configuration (selon permissions). |
| 13–17 | Modifier README.txt, `git add README.txt`, `git commit -m "Update README"`. GitHub reste inchangé jusqu'au `git push`. Ensuite la nouvelle version apparaît. |
| 18–19 | `git mv README.txt README.md`, ajouter `<h1>My App </h1>`, puis add, commit, push. GitHub rend le Markdown et le titre HTML. |
| 20–24 | Dans un autre dossier : `git clone URL` récupère fichiers, historique et origin. |
| 25–27 | Modifier index.html depuis GitHub et valider. Dans le clone : `git pull` récupère et intègre le commit ; le fichier change. Un second pull indique Already up to date si rien de nouveau. |
| 28–33 | `git log` affiche commits, auteurs, dates et messages ; `git log -- index.html` filtre par fichier ; `git log --oneline` condense ; `git log --graph` montre les branches ; `git log --oneline --graph --all` combine ; `git log -1` affiche le dernier commit. |
| 34 | `git gui` : unstaged/staged, diff, message et commit/push. Repository > Visualize All Branch History : graphe, liste des commits, détails et différences. |

## Partie 3 — Eclipse / EGit (questions 1 à 38)

1. Q1–3 : ouvrir Eclipse. Si EGit absent : Help > Install New Software > Add, URL https://download.eclipse.org/egit/updates ; sélectionner les composants compatibles, accepter la licence et redémarrer. Window > Show View > Other > Git > Git Repositories.
2. Q4–8 : les icônes permettent ajouter un dépôt local, cloner, créer, rafraîchir. Ajouter HelloGit (un dépôt réel généré par demo.sh, pas le simple dossier de rendu). Branches = références, Remotes = serveurs, Working Tree = fichiers, Tags = repères ; `.git` contient la base Git. Preferences > Team > Git > Configuration.
3. Q9–15 : configurer user.name et user.email ; créer un dépôt GitHub de test, copier URL ; Clone a Git repository, choisir destination et authentification autorisée.
4. Q16–25 : créer/importer le projet Eclipse-HelloGit fourni (File > Import > Existing Projects into Workspace). Classe `ma.estem.git.HelloGit` avec main affichant Hello Git !. Team > Share Project > Git, sélectionner le dépôt cloné (copier le projet dans son working tree si nécessaire). Les décorations Git signalent branche et états de fichiers. Vérifier le chemin du projet dans Properties > Resource.
5. Q26–31 : GitHub ne change pas avant push. Team > Commit, déplacer les fichiers Unstaged vers Staged, renseigner message et identité si manquants ; Commit. Les décorations de fichiers modifiés disparaissent après validation.
6. Q32–38 : Team > Push to Upstream, authentifier, actualiser GitHub ; les fichiers et le message sont visibles dans Commits. Ajouter TestGit.java : il est non suivi jusqu'à indexation et commit. Le fichier est fourni dans l'état final.

## Vérification

- `bash TP1-Git/demo.sh` depuis la racine du rendu : démonstration locale avec distant bare simulant GitHub, clone, push et pull réels en local.
- Java : depuis Eclipse-HelloGit, `javac -d bin src/ma/estem/git/*.java` puis `java -cp bin ma.estem.git.HelloGit`.
- Captures à réaliser sur votre PC : configuration, status, historique, GitHub, EGit staging et exécution Java. Aucune capture d'interface n'est simulée.
