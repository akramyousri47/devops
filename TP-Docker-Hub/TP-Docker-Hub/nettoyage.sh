#!/usr/bin/env bash
# TP Docker - exercice 20. Supprime uniquement les objets crees par ce TP.
set -u
docker ps -a
for n in web web2 web-dev serveur essai voisin voisin-web; do
  if docker container inspect "$n" >/dev/null 2>&1; then docker rm -f "$n"; fi
done
if docker network inspect labo >/dev/null 2>&1; then docker network rm labo; fi
if docker volume inspect donnees >/dev/null 2>&1; then docker volume rm donnees; fi
docker ps -a
