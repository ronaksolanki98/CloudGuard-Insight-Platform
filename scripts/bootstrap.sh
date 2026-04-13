#!/bin/bash
set -euo pipefail

echo "Bootstrapping base image..."
apt-get update -y
apt-get install -y curl unzip apt-transport-https
curl -sL https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > /usr/share/keyrings/msft.gpg
cat <<'EOF2' >/etc/apt/sources.list.d/azure-cli.list
deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/msft.gpg] https://packages.microsoft.com/repos/azure-cli/ 
EOF2
apt-get update -y
apt-get install -y azure-cli
