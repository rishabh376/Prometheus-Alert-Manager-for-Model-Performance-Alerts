#!/usr/bin/env bash
set -euo pipefail
kubectl apply -k k8s/
echo "deployed project-title-prometheus-alert-manager-for"
