#!/usr/bin/env bash
set -euo pipefail
kubectl rollout undo deploy/project-title-prometheus-alert-manager-for
