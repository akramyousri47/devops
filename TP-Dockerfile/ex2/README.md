# Exercice 2 — CMD et ENTRYPOINT
Depuis `TP-Dockerfile/ex2` :
```powershell
docker build -t salut:cmd -f Dockerfile.cmd .
docker run --rm salut:cmd
docker run --rm salut:cmd date
docker build -t salut:entry -f Dockerfile.entry .
docker run --rm salut:entry
docker run --rm salut:entry les ingénieurs
docker build -t ping:shell -f Dockerfile.shell .
docker build -t ping:exec -f Dockerfile.exec .
docker run -d --name p1 ping:shell
docker run -d --name p2 ping:exec
docker exec p1 ps
docker exec p2 ps
Measure-Command { docker stop p1 }
Measure-Command { docker stop p2 }
docker rm -f p1 p2
```
Résultats attendus : `Bonjour le monde`, puis la date ; avec ENTRYPOINT : `Bonjour le monde`, puis `Bonjour les ingénieurs`.

CMD seul est remplacé par la commande passée au run. Avec ENTRYPOINT exec, les arguments remplacent CMD et complètent ENTRYPOINT. La forme shell passe par `/bin/sh -c` ; la forme exec lance directement ping. La forme exec facilite la réception des signaux par le processus principal. Comparer les PID et les temps réels : le shell peut optimiser une commande simple en remplaçant son propre processus, donc une différence de durée n'est pas garantie.
