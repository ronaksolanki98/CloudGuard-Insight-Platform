# Architecture Overview

## System Design
- Azure VNet with public/private subnet separation and bastion-ready configuration.
- Network Security Groups guard SSH/monitoring ports and follow least-privilege rules.
- Linux VMs provisioned in private subnet, built with reusable Terraform `compute` module.
- Storage + monitoring components provisioned via dedicated modules, enabling horizontal scaling.
- Logging via Azure Log Analytics, with Prometheus-operated alert action groups.

## Component Interaction
1. Azure DevOps CI pipeline validates module syntax, init, plan operations per environment.
2. Manual approval gate in CD pipeline ensures governance before applying changes.
3. Terraform modules configure network, compute, storage, monitoring, and security.
4. Nodes register metrics via Node Exporter; Prometheus scrapes metrics and triggers Alertmanager.
5. Grafana dashboards (system + infrastructure) consume Prometheus data and expose alerts.

## Data Flow
- Infrastructure changes flow from Git to Azure DevOps, then to Terraform remote backend (Azure Storage).
- Monitoring metrics flow from VMs (Node Exporter) to Prometheus, then to Grafana and Alertmanager.
- Alert notifications propagate via webhook (Slack/email) configured in monitoring module and Prometheus rules




