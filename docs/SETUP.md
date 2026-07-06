# Setup - project-title-prometheus-alert-manager-for

Use case: Data Scientists need real-time alerts. Pain: Model accuracy drops unnoticed. Metric improves: Accuracy >95%, Slack alert triggers.

1. **Infra first**: `cd terraform && terraform init && terraform apply`
2. `kubectl apply -k k8s/ -n project-title-prometheus-alert-manager-for`
3. `kubectl port-forward svc/project-title-prometheus-alert-manager-for 8080:80 -n project-title-prometheus-alert-manager-for`
4. `curl localhost:8080/healthz`

Env vars: `PORT=8080`, `LOG_LEVEL=info`

Model health is monitored with data drift and latency alerts, not just uptime metrics.
