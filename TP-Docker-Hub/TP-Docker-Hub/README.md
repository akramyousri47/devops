# TP Docker — Commandes de base et partage sur Docker Hub

**Étudiant : Akram Yousri**

## Exécution

Démarrer Docker Desktop (conteneurs Linux). Les ports 8080 à 8083 doivent être libres. Dans **Git Bash**, depuis `TP-Docker-Hub` :

```bash
bash demo.sh 2>&1 | tee trace-docker.txt          # exercices 1 à 13
docker login -u IDENTIFIANT                       # exercice 16 : coller le jeton
bash partage.sh IDENTIFIANT                       # exercice 17
bash partage.sh IDENTIFIANT IDENTIFIANT_CAMARADE  # exercice 19
bash nettoyage.sh                                 # exercice 20
```

Les commandes ci-dessous peuvent aussi être tapées une par une dans PowerShell. Ne pas lancer `nettoyage.sh` avant l'exercice 17 : le conteneur `web` y est nécessaire.

## Partie 1 — Premiers pas

```powershell
docker version
docker info
docker run hello-world
```

`docker version` affiche le **client** (la commande) et le **serveur** (le démon `dockerd`). Sans partie Server, le démon est arrêté. Pour `hello-world`, le client contacte le démon, qui télécharge l'image depuis le **registre** Docker Hub, crée le conteneur et renvoie sa sortie au terminal.

## Partie 2 — Les images

```powershell
docker search nginx
docker pull nginx:alpine
docker pull nginx:latest
docker images
docker image inspect nginx:alpine
docker history nginx:alpine
docker rmi nginx:latest
```

- `nginx` équivaut à `docker.io/library/nginx:latest` : registre, compte et tag par défaut.
- `alpine` est plus légère que `latest`, car elle repose sur Alpine Linux au lieu de Debian.
- Dans `inspect` : `Cmd` est la commande lancée au démarrage, `ExposedPorts` le port documenté (80/tcp), `Env` les variables d'environnement.
- `history` montre les étapes de construction. Celles qui ne changent que les métadonnées (CMD, EXPOSE, ENV) font 0 octet.

## Partie 3 — Les conteneurs

```powershell
# Ex. 5 : interactif (dans le conteneur : cat /etc/os-release, ps aux, hostname, ls /home, exit)
docker run -it --rm ubuntu:24.04 bash
# Ex. 6 : arrière-plan, puis ouvrir http://localhost:8080
docker run -d --name web -p 8080:80 nginx:alpine
docker ps
# Ex. 7 : Ctrl+C pour quitter
docker logs -f web
docker stats
# Ex. 8 : modifier la page
docker exec -it web sh
#   cd /usr/share/nginx/html
#   echo "<h1>Bonjour depuis mon conteneur</h1>" > index.html
#   exit
# Ex. 9 : cycle de vie
docker run -d --name web2 -p 8081:80 nginx:alpine
docker stop web2
docker ps
docker ps -a
docker start web2
docker rm web2
docker rm -f web2
```

- Ex. 5 : `ps aux` ne montre que les processus du conteneur (bash a le PID 1), et `hostname` affiche l'identifiant du conteneur. Il est isolé du PC.
- Ex. 6 : `-p 8080:80` signifie port de l'hôte 8080 vers port 80 du conteneur.
- Ex. 8 : `exec` agit dans un conteneur existant, `run` en crée un nouveau. La modification reste dans ce conteneur, pas dans l'image.
- Ex. 9 : un conteneur arrêté existe toujours (`Exited`). `docker rm` est refusé s'il tourne ; `-f` le force.

## Partie 4 — Volumes et réseaux

```powershell
# Ex. 10
docker run --name essai alpine sh -c "echo important > /donnee.txt"
docker rm essai
docker run --rm alpine cat /donnee.txt
# Ex. 11
docker volume create donnees
docker run --rm -v donnees:/data alpine sh -c "echo important > /data/note.txt"
docker run --rm -v donnees:/data alpine cat /data/note.txt
docker volume ls
docker volume inspect donnees
```

- Ex. 10 : l'erreur « No such file or directory » est **attendue**. Le fichier était dans la couche d'écriture de `essai`, supprimée avec lui.
- Ex. 11 : le volume vit indépendamment des conteneurs, donc un autre conteneur relit `important`.

### Complément : dossier partagé et réseau

L'objectif de la partie 4 les annonce et le nettoyage cite `web-dev`, `serveur` et `labo`, mais le sujet reçu ne contient pas ces exercices. Version proposée :

```powershell
docker run -d --name web-dev -p 8082:80 -v "${PWD}/site:/usr/share/nginx/html:ro" nginx:alpine
docker network create labo
docker run -d --name serveur --network labo nginx:alpine
docker run --rm --network labo alpine wget -qO- http://serveur
```

Modifier `site/index.html` puis rafraîchir http://localhost:8082 : la page change sans recréer le conteneur. Sur un réseau créé par l'utilisateur, Docker fournit un DNS : `serveur` est joignable par son nom, sans publier de port.

## Partie 6 — Partager sur Docker Hub

**Ex. 16.** Sur https://hub.docker.com : créer un compte Personal, puis dans les paramètres, *Personal access tokens*, un jeton `tp-devops` avec les droits Read & Write. Ne jamais l'enregistrer dans ce dépôt.

```powershell
docker login -u IDENTIFIANT
# Ex. 17
docker commit -m "Page d'accueil personnalisée" web IDENTIFIANT/nginx-perso:1.0
docker push IDENTIFIANT/nginx-perso:1.0
# Ex. 19
docker rmi IDENTIFIANT/nginx-perso:1.0
docker run -d --name voisin-web -p 8083:80 IDENTIFIANT_CAMARADE/nginx-perso:1.0
```

- `commit` transforme l'état du conteneur en image. En pratique, un Dockerfile est préférable, car il est reproductible.
- Un jeton est préférable au mot de passe : droits limités et révocation indépendante.

**Écarts avec le sujet.** L'image `monapp` vient de la partie 5, absente du sujet reçu : les commandes `monapp` et `voisin` (port 5001) ne sont donc pas exécutées. La ligne `docker tag monapp:1.1 etudiant-a/ nginx-perso:1.0` contient un espace en trop, qui provoque une erreur ; sans l'espace, elle remplacerait la page personnalisée par `monapp`. Elle est inutile ici, `docker commit` donnant déjà le bon nom.

## Partie 7 — Nettoyage

```powershell
docker ps -a
docker rm -f web web-dev serveur voisin-web
docker network rm labo
docker volume rm donnees
```

Le volume se supprime à part : il n'est pas effacé avec les conteneurs.

## Validation

Les scripts ont été testés sur un démon Docker sans accès à Docker Hub, avec des images de remplacement. Les vrais téléchargements, le `push` et l'exécution sous Windows restent à faire. Compléter [RESULTATS.md](RESULTATS.md) après les essais.
