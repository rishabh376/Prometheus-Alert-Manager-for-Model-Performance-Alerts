# Security - project-title-prometheus-alert-manager-for

What we do:
- Trivy scan in CI - blocks HIGH/CRITICAL
- Cosign sign images
- Non-root UID 10001, readOnlyRootFilesystem
- NetworkPolicy default-deny
- RBAC least-privilege
- Secrets via External Secrets / Vault (not in git)
- Dependabot + CodeQL on

Threat model: production pain - architect pick

We treat model artifacts as first-class delivery items, with versioning, validation, and drift checks.
