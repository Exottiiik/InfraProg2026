#!/usr/bin/env bash
set -euo pipefail

region="us-east-1"
buckets=(
  "heh-tfstate-dev-ag"
  "heh-tfstate-staging-ag"
  "heh-tfstate-prod-ag"
)

echo "Ce script va créer/configurer des buckets S3 dans ${region}."
echo "Assure-toi que le profil AWS actif est bien celui du Learner Lab."
read -r -p "Continuer ? (oui/non) " confirmation
[[ "$confirmation" == "oui" ]] || { echo "Annulé."; exit 1; }

for bucket in "${buckets[@]}"; do
  echo "Création de ${bucket}..."

  # Pour us-east-1, ne pas ajouter LocationConstraint.
  aws s3api create-bucket \
    --bucket "$bucket" \
    --region "$region" \
    --object-ownership BucketOwnerEnforced

  aws s3api put-public-access-block \
    --bucket "$bucket" \
    --region "$region" \
    --public-access-block-configuration \
    BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

  aws s3api put-bucket-encryption \
    --bucket "$bucket" \
    --region "$region" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'

  aws s3api put-bucket-versioning \
    --bucket "$bucket" \
    --region "$region" \
    --versioning-configuration Status=Enabled

  echo "${bucket} créé et configuré."
done