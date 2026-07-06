# prometheus-alert-manager-for-Model-Performance-Alerts

> Use case: Data Scientists need real-time alerts. Pain: Model accuracy drops unnoticed. Metric improves: Accuracy >95%, Slack alert triggers.

**Domain:** mlops | **Complexity:** intermediate | **Stack:** Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO

| | |
|---|---|
| Use case | Use case: Data Scientists need real-time alerts. Pain: Model accuracy drops unnoticed. Metric improves: Accuracy >95%, Slack alert triggers. |
| Pain point | production pain - architect pick |
| Success metric | TBD |
| Cost | $0/mo on GitHub Free |

## Why this exists

production pain - architect pick. Use case: Data Scientists need real-time alerts. Pain: Model accuracy drops unnoticed. Metric improves: Accuracy >95%, Slack alert triggers.

> This project standardizes model workflow, registry, and serving so data science work is reproducible and reliable.

## Quick start

```bash
docker build -t project-title-prometheus-alert-manager-for:local .
docker run -p 8080:8080 project-title-prometheus-alert-manager-for:local
curl http://localhost:8080/healthz
```

## Architecture

```
GitHub CI -> GHCR -> K8s -> Prometheus -> Grafana
     ^                         |
   FluxCD <--------------------+
```

See `docs/ARCHITECTURE.md`

## Infrastructure

Full spec: `terraform/INFRA_REQUIREMENTS.md`

TL;DR: K8s cluster, 2-10 pods HPA, $0 on GitHub Free

## Docs

- `docs/ARCHITECTURE.md` - components, tradeoffs
- `docs/DESIGN_DISCUSSION.md` - how we decided to build this
- `docs/DEPLOYMENT.md` - GitOps, rollback
- `docs/SECURITY.md` - threat model
- `docs/TROUBLESHOOTING.md` - 3am runbook
- `terraform/INFRA_REQUIREMENTS.md` - **infra: CPU/RAM/storage/cost**

Interview prep: `interview/`
