# Monitoring Documentation

## Metrics
- CPU usage: Calculated as `100 - idle%` (PromQL: `100 - avg(irate(node_cpu_seconds_total{mode="idle"}[5m])) * 100`).
- Memory utilization: Uses total vs available memory reported by Node Exporter.
- Disk usage: Tracks used space excluding `tmpfs` mounts.
- Network traffic: Monitors transmit/receive rates for each VM interface.

## Dashboards
1. **System Metrics Dashboard**: Visualizes CPU, memory, and disk usage across nodes.
2. **Infrastructure Overview Dashboard**: Displays VM counts and network throughput per instance.

## Alert Rules
- `HighCPUUsage`: Fires when averaged CPU consumption exceeds 75% for 3 minutes (severity: warning).
- `LowDiskSpace`: Triggers when disk utilization surpasses 85% (critical).
- `VMDown`: Prometheus `up` metric indicates node is not reporting (critical).

## Alerting Destination
- Alerts route to Slack/email via webhook configured in `monitoring` Terraform module.
- Prometheus is configured to notify Alertmanager, which in turn invokes the webhook receiver.
