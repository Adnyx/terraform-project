# Projet Terraform + GitHub Actions (heh)

## Buckets d'état Terraform
Créés une seule fois par `scripts/create_bucket.sh adnyx` (us-east-1) :
- heh-tfstate-dev-adnyx
- heh-tfstate-staging-adnyx
- heh-tfstate-prod-adnyx

(j'ai du mettre 'adnyx' parce que le nom de base était déjà pris)

accès public bloqué, versioning activé, chiffrement SSE-S3 par défaut.

## Intégration continue
Chaque Pull Request vers main lance le workflow CI Terraform (.github/workflows/ci.yml).

Protection de main : 1 approbation + check obligatoire.
