---
paths:
  - "**/Dockerfile*"
  - "**/*.tf"
  - "**/*.hcl"
  - "**/*.yml"
  - "**/*.yaml"
  - ".github/workflows/**"
  - ".gitlab-ci.yml"
  - "**/k8s/**"
  - "**/helm/**"
  - "**/charts/**"
  - "**/manifests/**"
  - "**/ansible/**"
---

# DevOps / infrastructure rules

## Docker
- Base images: digest-pinned in production (`image@sha256:...`). Never `latest`.
- Multi-stage builds. Final stage from minimal base (distroless, alpine, slim).
- Non-root user: `USER nonroot:nonroot` or create dedicated user. Document if root is required.
- `COPY` specific files — never `COPY . .` in production stages.
- `HEALTHCHECK` on every service image.
- `.dockerignore` mirrors `.gitignore` + excludes test/docs/local config.
- No secrets in `ARG` or `ENV` — use runtime secret injection.

## Kubernetes
- Resource `requests` and `limits` on every container. No unbounded pods.
- Liveness ≠ readiness ≠ startup probes — define all three correctly.
  - Startup: for slow-start apps. Liveness: crash detection. Readiness: traffic control.
- Never put secrets in ConfigMaps. Use Secrets + External Secrets Operator or Vault.
- `PodDisruptionBudget` for all stateful services and critical deployments.
- `HorizontalPodAutoscaler` on CPU/memory + custom metrics for variable load.
- NetworkPolicies: default-deny, explicit allow. Document every allow rule.
- `topologySpreadConstraints` for availability zone distribution.
- Rollout strategy: `RollingUpdate` with `maxSurge`/`maxUnavailable` set deliberately.

## Terraform
- Remote state always (S3 + DynamoDB lock, GCS, Terraform Cloud).
- `terraform fmt`, `terraform validate`, `tflint`, `checkov` before every PR.
- No hard-coded region, account ID, or credentials in `.tf` files. Use variables.
- Required providers pinned to exact version. Modules pinned to tag or commit.
- Tag all resources: `team`, `env`, `project`, `managed-by = "terraform"`.
- `for_each` over `count` for resource sets to avoid index drift on deletion.
- Workspace strategy: separate state per environment (dev/staging/prod).
- `terraform plan` output always attached to PR. Never apply without review.

## CI/CD (GitHub Actions)
- Pin all actions to commit SHA: `uses: actions/checkout@<sha>`.
- Secrets via GitHub Secrets or OIDC — never in YAML.
- Workflow structure: lint+typecheck → unit tests → build → integration → deploy.
- Fail fast: `fail-fast: true` in matrix strategies unless explicitly overriding.
- Artifact retention: ≤7 days for build artifacts, ≤30 days for test results.
- Caching: always cache deps (npm, pip, go modules) keyed on lockfile hash.
- OIDC for cloud auth — never store long-lived credentials in secrets.
- Concurrency groups to prevent parallel deploys to same environment.

## Observability
- Every service must emit: logs (structured JSON), metrics (Prometheus/OTEL), traces (OTEL).
- Logs: no PII in logs without masking. Include request ID on every log line.
- Alerts: define SLOs before shipping. Alert on SLO burn rate, not raw metrics.
- Dashboards: p50/p95/p99 latency, error rate, saturation per service.

## Security
- SAST in CI (Semgrep, Checkov for IaC).
- Container image scanning in CI (Trivy, Grype).
- Least-privilege IAM everywhere. No wildcard Actions or Resources.
- Rotate secrets on schedule. Alert on secret age > 90 days.
