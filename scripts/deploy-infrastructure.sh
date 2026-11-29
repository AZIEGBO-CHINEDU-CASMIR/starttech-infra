#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT/terraform"

echo "Starting StartTech infrastructure deployment checks..."

terraform fmt -check -recursive
terraform init -input=false
terraform validate

echo "Creating Terraform execution plan..."
terraform plan -input=false -out=starttech.tfplan

if [[ "${TF_APPLY:-false}" == "true" ]]; then
    echo "Applying Terraform infrastructure..."
    terraform apply -input=false -auto-approve starttech.tfplan
else
    echo "Plan completed. No AWS resources were created."
    echo "Set TF_APPLY=true when deployment is approved."
fi
