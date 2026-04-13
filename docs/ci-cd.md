# CI/CD Documentation

## Terraform CI (`terraform-ci.yml`)
- Triggers on `main` branch pushes and pull requests.
- Installs Terraform, validates formatting, and runs `terraform fmt`, `init`, `validate`, and `plan` in the selected environment.
- Enforces the remote backend using Azure Storage for shared state.

## Terraform CD (`terraform-cd.yml`)
- Manual trigger with environment parameter ensures promotion controls across dev/staging/prod.
- Uses `ManualValidation` task to queue approval from platform team.
- Runs `terraform init` and `apply` (with `-auto-approve`) once approval completes.

## Monitoring Deployment (`monitoring-deploy.yml`)
- Triggered on `main` to keep stack in sync with configuration.
- Pulls latest Docker images, spins up Prometheus, Grafana, and Node Exporter services, and verifies they are running.
- Supports retries by re-running the pipeline and relies on Docker Compose idempotency.
