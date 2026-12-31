#!/usr/bin/env bash
# TP Docker - exercices 1 a 13 (sans compte Docker Hub).
# Usage : bash demo.sh 2>&1 | tee trace-docker.txt
set -eu
export MSYS_NO_PATHCONV=1   # Git Bash (Windows) : ne pas transformer /data en C:/...
cd "$(dirname "$0")"
ici=$(pwd -W 2>/dev/null || pwd)

titre() { printf '\n===== %s =====\n' "$*"; }
run()   { printf '\n$ %s\n' "$*"; "$@"; }
page()  { # attend que le serveur reponde, puis affiche la page
  printf '\n$ curl %s\n' "$1"
  for _ in 1 2 3 4 5 6 7 8 9 10; do
    if curl -fsS "$1" 2>/dev/null; then echo; return 0; fi
    sleep 1
  done
  echo "ERREUR : $1 ne repond pas"; return 1
}

docker info >/dev/null 2>&1 || { echo "Docker n'est pas demarre : lancez Docker Desktop."; exit 1; }
# Ne jamais ecraser des objets qui existent deja sur le PC
for n in web web2 web-dev serveur essai; do
  if docker container inspect "$n" >/dev/null 2>&1; then
    echo "Le conteneur '$n' existe deja. S'il vient de ce TP : bash nettoyage.sh"; exit 1
  fi
done
if docker volume inspect donnees >/dev/null 2>&1; then echo "Le volume 'donnees' existe deja : bash nettoyage.sh"; exit 1; fi
if docker network inspect labo >/dev/null 2>&1; then echo "Le reseau 'labo' existe deja : bash nettoyage.sh"; exit 1; fi

titre "Exercice 1 - Installation"
run docker version
run docker info

titre "Exercice 2 - Premier conteneur"
run docker run --rm hello-world

titre "Exercice 3 - Rechercher et telecharger"
run docker search --limit 5 nginx
run docker pull nginx:alpine
run docker pull nginx:latest
run docker images

titre "Exercice 4 - Inspecter une image"
run docker image inspect --format 'Cmd={{json .Config.Cmd}} Ports={{json .Config.ExposedPorts}} Env={{json .Config.Env}}' nginx:alpine
run docker history nginx:alpine
run docker rmi nginx:latest

titre "Exercice 5 - Conteneur ubuntu"
run docker run --rm ubuntu:24.04 bash -c "cat /etc/os-release; ps aux; hostname; ls /home"

titre "Exercice 6 - Serveur web en arriere-plan"
run docker run -d --name web -p 8080:80 nginx:alpine
run docker ps
page http://localhost:8080

titre "Exercice 7 - Observer"
run docker logs --tail 5 web
run docker stats --no-stream web

titre "Exercice 8 - Modifier le conteneur"
run docker exec web sh -c 'echo "<h1>Bonjour depuis mon conteneur</h1>" > /usr/share/nginx/html/index.html'
page http://localhost:8080

titre "Exercice 9 - Cycle de vie (web2, absent du sujet, est cree ici)"
run docker run -d --name web2 -p 8081:80 nginx:alpine
page http://localhost:8081
run docker stop web2
run docker ps
run docker ps -a
run docker start web2
if run docker rm web2; then echo "ERREUR : la suppression aurait du etre refusee"; exit 1
else echo "-> refus attendu : le conteneur tourne"; fi
run docker rm -f web2

titre "Exercice 10 - Donnees ephemeres"
run docker run --name essai alpine sh -c "echo important > /donnee.txt"
run docker rm essai
if run docker run --rm alpine cat /donnee.txt; then echo "ERREUR : le fichier ne devrait pas exister"; exit 1
else echo "-> erreur attendue : le fichier a disparu avec le conteneur"; fi

titre "Exercice 11 - Volume nomme"
run docker volume create donnees
run docker run --rm -v donnees:/data alpine sh -c "echo important > /data/note.txt"
run docker run --rm -v donnees:/data alpine cat /data/note.txt
run docker volume ls
run docker volume inspect donnees

titre "Complement - Partager un dossier du PC (web-dev)"
run docker run -d --name web-dev -p 8082:80 -v "$ici/site:/usr/share/nginx/html:ro" nginx:alpine
page http://localhost:8082

titre "Complement - Deux conteneurs sur un reseau (labo, serveur)"
run docker network create labo
run docker run -d --name serveur --network labo nginx:alpine
sleep 2
run docker run --rm --network labo alpine wget -qO- http://serveur

titre "Termine"
echo "Le conteneur 'web' reste actif : il sert a l'exercice 17 (bash partage.sh)."
