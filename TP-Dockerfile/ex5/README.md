# Exercice 5 — .dockerignore
Comme demandé dans le sujet, le code reste dans ex4. Depuis la racine du TP, faire `cd ex4`.
Le .dockerignore livré correspond à l'état final. Pour comparer les deux états, on le déplace temporairement hors du contexte. Utiliser exclusivement les données fictives ci-dessous et ne pas pousser l'image de démonstration vers un registre.
```powershell
npm install
New-Item -ItemType Directory -Force logs | Out-Null
Set-Content logs/app.log 'debug'
Set-Content .env 'DB_PASSWORD=DEMO_FICTIVE'
$backup = Join-Path ([System.IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
Move-Item -LiteralPath .dockerignore -Destination $backup
try {
    docker build --progress=plain --no-cache -t api:ctx-avant . 2>&1 | Tee-Object -Variable avant | Out-Host
    $avant | Select-String 'transferring context'
    docker run --rm api:ctx-avant ls -a /app
} finally {
    Move-Item -LiteralPath $backup -Destination .dockerignore
}
docker build --progress=plain --no-cache -t api:ctx . 2>&1 | Tee-Object -Variable apres | Out-Host
$apres | Select-String 'transferring context'
docker run --rm api:ctx ls -a /app
docker image rm api:ctx-avant
```
Résultat attendu : le contexte diminue ; `.env`, logs, Dockerfiles et les dépendances locales ne sont plus copiés. `node_modules` demeure dans l'image finale car npm install l'y crée. Le .gitignore protège séparément le dépôt Git ; il ne remplace pas .dockerignore. npm install local peut produire un package-lock.json, qui peut être conservé dans Git. Nettoyer le fichier fictif et les logs après la démonstration si souhaité.
