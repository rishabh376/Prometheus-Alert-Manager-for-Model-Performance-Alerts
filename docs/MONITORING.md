# Monitoring - project-title-prometheus-alert-manager-for

- Prometheus scrapes `/metrics` every 15s
- Grafana dashboard: `monitoring/grafana-dashboard.json`
- Alerts include high error rate, crash loops, and latency spikes.

SLO: 99.9% availability, p95 < 250ms
Error budget: 43m/month

Model health is monitored with data drift and latency alerts, not just uptime metrics.
