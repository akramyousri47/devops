# Exercice 6 — Réduire la taille d'une image
```powershell
docker pull python:3.12
docker pull python:3.12-slim
docker pull python:3.12-alpine
docker images python
docker build -t curl:gros -f Dockerfile.gros .
docker build -t curl:leger -f Dockerfile.leger .
docker images curl
docker history curl:gros
docker history curl:leger
docker run --rm curl:gros curl --version
docker run --rm curl:leger curl --version
```
Python complet : Debian et nombreux outils ; slim : Debian réduit ; alpine : distribution légère utilisant musl. Les tailles varient selon l'architecture et les versions. Alpine est souvent plus petite, mais peut poser des problèmes de compatibilité avec certaines bibliothèques.

Dans Dockerfile.gros, les listes apt restent stockées dans une couche antérieure même après suppression. Dans Dockerfile.leger, installation et nettoyage se font dans une même couche et `--no-install-recommends` évite les dépendances recommandées non indispensables. L'image légère devrait donc être plus petite. Les deux images doivent fournir curl.
