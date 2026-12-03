# Exercice 4 — Cache Docker
Depuis `TP-Dockerfile/ex4`, construire chaque variante avant de modifier le code. Les commandes suivantes restaurent le code original à la fin.
```powershell
$original = Get-Content server.js -Raw
docker build -t api:lent -f Dockerfile.lent .
$original.Replace('API des salles','API des salles v2') | Set-Content server.js -Encoding utf8
Measure-Command { docker build -t api:lent -f Dockerfile.lent . | Out-Host }
docker build -t api:rapide .
$original.Replace('API des salles','API des salles v3') | Set-Content server.js -Encoding utf8
Measure-Command { docker build -t api:rapide . | Out-Host }
docker run -d --name api -p 3000:3000 api:rapide
Invoke-RestMethod http://localhost:3000
docker rm -f api
[System.IO.File]::WriteAllText((Join-Path (Get-Location).Path 'server.js'), $original)
```
Résultat attendu : JSON avec message et nom du conteneur. Dans Dockerfile.lent, COPY . . précède npm install : modifier le code invalide le cache de l'installation. Dans Dockerfile, les manifestes sont copiés avant le code ; npm install reste en cache si les manifestes sont inchangés. C'est le mécanisme illustré à la page 7 du sujet. Relever les durées et les mentions CACHED ; aucune durée exacte n'est garantie.
