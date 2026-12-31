#!/usr/bin/env bash
# TP Docker - exercices 17 et 19. Faire d'abord : docker login -u IDENTIFIANT
# Usage : bash partage.sh IDENTIFIANT [IDENTIFIANT_CAMARADE]
set -eu
[ $# -ge 1 ] || { echo "Usage : bash partage.sh IDENTIFIANT [IDENTIFIANT_CAMARADE]"; exit 1; }
image="$1/nginx-perso:1.0"
run() { printf '\n$ %s\n' "$*"; "$@"; }

docker container inspect web >/dev/null 2>&1 || { echo "Conteneur 'web' absent : lancez d'abord bash demo.sh"; exit 1; }

echo "===== Exercice 17 - Creer et publier l'image ====="
run docker commit -m "Page d'accueil personnalisee" web "$image"
run docker images "$1/nginx-perso"
run docker push "$image"

if [ $# -ge 2 ]; then
  echo; echo "===== Exercice 19 - Image du camarade ====="
  if docker container inspect voisin-web >/dev/null 2>&1; then run docker rm -f voisin-web; fi
  run docker rmi "$image"
  run docker run -d --name voisin-web -p 8083:80 "$2/nginx-perso:1.0"
  # le serveur peut mettre quelques secondes a repondre
  for _ in 1 2 3 4 5 6 7 8 9 10; do
    curl -fsS http://localhost:8083 >/dev/null 2>&1 && break
    sleep 1
  done
  run curl -fsS http://localhost:8083
else
  echo; echo "Exercice 19 : relancez avec l'identifiant de votre camarade en 2e argument."
fi
