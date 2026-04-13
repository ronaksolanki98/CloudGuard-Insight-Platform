#!/bin/bash
set -euo pipefail

VERSION="1.7.5"
USER="nodeusr"

useradd --system --no-create-home --shell /sbin/nologin "$USER" || true
curl -LO https://github.com/prometheus/node_exporter/releases/download/v${VERSION}/node_exporter-${VERSION}.linux-amd64.tar.gz

mkdir -p /tmp/node_exporter
cd /tmp/node_exporter

tar xzf node_exporter-${VERSION}.linux-amd64.tar.gz
mv node_exporter-${VERSION}.linux-amd64/node_exporter /usr/local/bin/
chown "$USER":"$USER" /usr/local/bin/node_exporter

cat <<'UNIT_EOF' >/etc/systemd/system/node_exporter.service
[Unit]
Description=Prometheus Node Exporter
After=network.target

[Service]
User=${USER}
ExecStart=/usr/local/bin/node_exporter --collector.diskstats.ignored-mount-points="^/(sys|proc|dev|host|etc)($|/)"
Restart=on-failure

[Install]
WantedBy=multi-user.target
UNIT_EOF

systemctl daemon-reload
systemctl enable node_exporter
systemctl start node_exporter
