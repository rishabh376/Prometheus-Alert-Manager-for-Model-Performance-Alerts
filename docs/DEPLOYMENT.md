# Deployment - project-title-prometheus-alert-manager-for

**Use case:** Use case: Data Scientists need real-time alerts. Pain: Model accuracy drops unnoticed. Metric improves: Accuracy >95%, Slack alert triggers.

## Infra requirements
→ `terraform/INFRA_REQUIREMENTS.md` - CPU/RAM/storage/network/cost breakdown

## GitOps
Flux watches `main` and reconciles changes automatically.

## Rollback
```
./scripts/rollback.sh
kubectl rollout undo deploy/project-title-prometheus-alert-manager-for -n project-title-prometheus-alert-manager-for
```
Usually < 30 sec.

## Cost
GitHub Free - $0/mo

We treat model artifacts as first-class delivery items, with versioning, validation, and drift checks.
