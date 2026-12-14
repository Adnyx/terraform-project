#!/usr/bin/env bash
# Script d'amorçage : crée les buckets S3 qui stockent l'état Terraform.
# À lancer UNE seule fois, avant le premier "terraform init".
# Usage : ./scripts/create_bucket.sh [suffixe]
set -euo pipefail

REGION="us-east-1"
PROJECT="heh"
SUFFIX="${1:-}"                  # optionnel, si les noms sont déjà pris
ENVS=("dev" "staging" "prod")

for ENV in "${ENVS[@]}"; do
  BUCKET="${PROJECT}-tfstate-${ENV}${SUFFIX:+-$SUFFIX}"

  if aws s3api head-bucket --bucket "$BUCKET" 2>/dev/null; then
    echo "[$BUCKET] existe déjà dans ton compte, on ne le recrée pas"
  else
    echo "[$BUCKET] création..."
    aws s3api create-bucket --bucket "$BUCKET" --region "$REGION"
  fi

  echo "[$BUCKET] blocage de tout accès public"
  aws s3api put-public-access-block --bucket "$BUCKET" \
    --public-access-block-configuration \
    BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

  echo "[$BUCKET] activation du versioning"
  aws s3api put-bucket-versioning --bucket "$BUCKET" \
    --versioning-configuration Status=Enabled

  echo "[$BUCKET] chiffrement par défaut (SSE-S3)"
  aws s3api put-bucket-encryption --bucket "$BUCKET" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'
done

echo "Terminé. Vérification :"
aws s3 ls | grep "${PROJECT}-tfstate"
