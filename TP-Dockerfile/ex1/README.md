# Exercice 1 — Premier Dockerfile
Depuis `TP-Dockerfile/ex1` :
```powershell
docker build -t monsite:1.0 .
docker run -d --name site -p 8080:80 monsite:1.0
Invoke-WebRequest http://localhost:8080 -UseBasicParsing
docker image inspect --format '{{.Config.Labels}}' monsite:1.0
docker history monsite:1.0
docker rm -f site
docker build -t monsite:sans-expose -f Dockerfile.sans-expose .
docker run -d --name site -p 8080:80 monsite:sans-expose
Invoke-WebRequest http://localhost:8080 -UseBasicParsing
docker rm -f site
```
Ouvrir http://localhost:8080 avant chaque suppression. Résultat attendu : « Mon premier Dockerfile ».

**Réponses :** CMD et ENTRYPOINT sont hérités de nginx:alpine. Le site reste accessible sans instruction EXPOSE explicite, car `-p 8080:80` publie le port. De plus, nginx:alpine déclare déjà le port 80 : retirer la ligne du Dockerfile enfant ne supprime pas cette métadonnée héritée. EXPOSE documente le port, mais ne le publie pas.
