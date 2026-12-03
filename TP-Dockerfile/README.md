# TP Dockerfile — DevOps

**Étudiant : Akram Yousri**

Correction et fichiers sources des six exercices du sujet « Écrire de bons Dockerfiles ».

| Exercice | Objectif | Dossier |
|---|---|---|
| 1 | Nginx et EXPOSE | [ex1](ex1/README.md) |
| 2 | CMD, ENTRYPOINT, shell et exec | [ex2](ex2/README.md) |
| 3 | ARG et ENV | [ex3](ex3/README.md) |
| 4 | Cache de construction | [ex4](ex4/README.md) |
| 5 | .dockerignore | [ex5](ex5/README.md) (code dans ex4, comme demandé) |
| 6 | Taille des images | [ex6](ex6/README.md) |

## Exécution
Démarrer Docker Desktop en mode conteneurs Linux. Dans PowerShell, vérifier `docker version` puis suivre les commandes de chaque README depuis son dossier (sauf ex5, qui utilise ex4). Node.js et npm sont requis sur le PC pour ex5. Les ports 8080 et 3000 doivent être libres ; utiliser un autre port hôte si nécessaire. Les noms des conteneurs doivent également être libres.

Les fichiers suivent les versions du sujet. Deux variantes supplémentaires permettent de comparer EXPOSE et la forme exec. Le .dockerignore final est livré directement ; ex5 explique comment reproduire l'état initial sans le supprimer définitivement.

## Validation
La syntaxe JavaScript et le JSON ont été vérifiés. Docker n'est pas disponible dans l'environnement de préparation : les sorties décrites sont attendues, non mesurées. Compléter [RESULTATS.md](RESULTATS.md) après les essais sur Docker Desktop. Ne jamais publier de secrets réels ou de fichiers .env.
