# Enterprise Cloud Infrastructure Automation & Monitoring Platform

## Project Overview
- Automates Azure infrastructure provisioning with Terraform modules and environment isolation.
- Aligns CI/CD with Azure DevOps pipelines for infrastructure and monitoring stacks.
- Provides monitoring via Prometheus + Node Exporter and observability dashboards through Grafana.
- Containerizes components with Docker and orchestrates via docker compose.

## Architecture
```
              [Azure DevOps CI/CD]
                      |
      +---------------+----------------+
      |                                |
 [Terraform Infra]             [Monitoring Deployment]
      |                                |
 [Azure Resource Group]         [Docker + Prometheus/Grafana]
      |                                |
[Network | Compute | Storage | Security]
```

## Repo Layout
- `terraform/`: Modular infrastructure, provider config, multi-environment workspaces.
- `azure-devops/`: YAML pipelines for Terraform CI/CD and monitoring deployments.
- `monitoring/`: Prometheus + Grafana configs and dashboards.
- `docker/`: Dockerfiles and compose files for monitoring services.
- `scripts/`: Bootstrap, Node Exporter install, and monitoring orchestration helpers.
- `docs/`: Architecture, setup, CI/CD, and monitoring guidance.
- `.env.example`: Secure variable definitions.

## Quickstart
1. Populate `.env` with Azure credentials, Grafana password, and webhook endpoints.
2. Run Terraform CI pipeline (`azure-devops/pipelines/terraform-ci.yml`) to validate plans.
3. Trigger Terraform CD pipeline for the target environment with manual approval.
4. Deploy monitoring stack via `monitoring-deploy.yml` or `docker/docker-compose.yml` locally.
5. Access Grafana at `http://localhost:3000` with credentials from `.env`.

## Best Practices
- Reuse modules and maintain strict tagging via `default_tags`.
- Keep secrets in Azure Key Vault and reference them securely instead of hardcoding.
- Validate Terraform formatting before runs and require manual approvals in CD.
- Monitor health using Prometheus alert rules and Grafana dashboards.
