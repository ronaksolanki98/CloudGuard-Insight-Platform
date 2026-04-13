#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MONITORING_DIR="${SCRIPT_DIR}/.."

if ! command -v docker >/dev/null; then
  curl -fsSL https://get.docker.com -o /tmp/get-docker.sh
  sh /tmp/get-docker.sh
  usermod -aG docker "${SUDO_USER:-$(whoami)}"
fi

if ! command -v docker-compose >/dev/null; then
  apt-get update -y
  apt-get install -y docker-compose-plugin
fi

cd "${MONITORING_DIR}/docker"
docker compose down || true
bash "${MONITORING_DIR}/scripts/install_node_exporter.sh"
docker compose pull
docker compose up -d
