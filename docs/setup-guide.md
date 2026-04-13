# Setup Guide

## Prerequisites
- Azure subscription with permissions to create resource groups, storage accounts, and VMs.
- Service principal secrets stored securely (recommend Azure Key Vault).
- Azure DevOps project with service connection named `TerraformServiceConnection`.
- Local workstation with Docker, Terraform 1.5+, and Azure CLI installed.

## Azure Configuration
1. Create Azure Storage Account + Container for Terraform backend (`infra-terraform-backend`).
2. Generate a service principal and add secrets to Azure DevOps variable group, referencing `.env.example`.
3. Ensure Key Vault access policies allow retrieving secrets and assign managed identity.

## Deployment Steps
1. Clone repository and copy `.env.example` to `.env`, then populate values.
2. Run `terraform fmt`, `terraform validate`, and `terraform plan` via Azure DevOps CI pipeline for target environment.
3. After manual approval, trigger CD pipeline, selecting the appropriate environment parameter.
4. Deploy monitoring services via Azure DevOps `monitoring-deploy.yml` or manually run `docker compose up -d`.
5. Bootstrap VMs using `scripts/bootstrap.sh` and `scripts/install_node_exporter.sh` for metrics collection.
