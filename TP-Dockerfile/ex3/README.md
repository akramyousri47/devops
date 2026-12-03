# Exercice 3 — ARG et ENV
```powershell
docker build -t params:1 .
docker run --rm params:1
docker build -t params:2 --build-arg ALPINE_VERSION=3.19 --build-arg BUILD_DATE=2026-11-12 .
docker run --rm params:2
docker run --rm -e APP_ENV=recette params:2
```
Sorties attendues : production et date inconnue avec Alpine 3.20.x ; production et 2026-11-12 avec Alpine 3.19.x ; recette et même date au dernier lancement.

ARG sert à paramétrer la construction ; ENV persiste dans le conteneur et peut être modifiée avec `-e`. BUILD_DATE n'est pas une variable d'exécution, mais sa valeur est incorporée dans APP_MESSAGE pendant le build. Ne pas utiliser ARG ou ENV pour transmettre des secrets de construction.
