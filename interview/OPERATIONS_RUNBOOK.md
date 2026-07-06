# Operations Runbook - project-title-prometheus-alert-manager-for

Use case: Data Scientists need real-time alerts. Pain: Model accuracy drops unnoticed. Metric improves: Accuracy >95%, Slack alert triggers.

**On-call? Read this first.**

## Deploy
```
kubectl apply -k k8s/ -n project-title-prometheus-alert-manager-for
kubectl rollout status deploy/project-title-prometheus-alert-manager-for -n project-title-prometheus-alert-manager-for
```

## Rollback (when things go red)
```
./scripts/rollback.sh
# usually < 30sec
```

## Scale up NOW
```
kubectl scale deploy/project-title-prometheus-alert-manager-for --replicas=10 -n project-title-prometheus-alert-manager-for
```

## Logs
```
kubectl logs -l app=project-title-prometheus-alert-manager-for -n project-title-prometheus-alert-manager-for -f --tail=200
```

## Crashloop?
```
kubectl describe pod -l app=project-title-prometheus-alert-manager-for -n project-title-prometheus-alert-manager-for
kubectl logs <pod> --previous -n project-title-prometheus-alert-manager-for
```
90% of the time: missing env var in ConfigMap.

## Metrics
`curl localhost:8080/metrics` or Grafana dashboard in `monitoring/`

## DR / Failover
See `docs/DISASTER_RECOVERY.md` - RTO 15m

We actually tested this. 11 min.
