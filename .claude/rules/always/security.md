---
# No paths — always loaded
---

# Security rules

## Secret detection
- Never write raw secrets into source files.
- Acceptable: env vars, secret managers (Vault, AWS SM, GCP SM, Doppler), .env files loaded at runtime.
- If a pattern matches a secret, flag immediately and refuse to write it.
- .env files: only .env.example is safe to edit. Treat real .env as off-limits.

## Secret patterns to flag
- AWS: `AKIA[0-9A-Z]{16}` or 40-char base64 strings near "aws"
- GitHub: `gh[ps]_[A-Za-z0-9]{36,}`
- OpenAI: `sk-[A-Za-z0-9]{48}`
- Anthropic: `sk-ant-[A-Za-z0-9\-_]{90,}`
- Stripe: `sk_live_` or `sk_test_`
- Private keys: `-----BEGIN * PRIVATE KEY-----`
- Generic: `(password|secret|token)\s*[:=]\s*["'][^"']{8,}`
- DB URLs with credentials: `(postgres|mysql|mongodb)://[^:]+:[^@]+@`

## OWASP essentials
- SQL: parameterized queries always. Never string-concat user input into a query.
- Auth: bcrypt/argon2 for passwords, standard JWT libs for tokens. Never roll own crypto.
- Input: treat all external input (HTTP body, params, headers, file uploads) as untrusted.
- CORS: flag any `*` origin in production configs.
- Uploads: validate type + size, never execute uploaded files.
- Redirects: validate against allowlist. Flag open redirects.
- Deps: note known CVEs when adding packages (npm audit / pip-audit / govulncheck / composer audit).

## Infrastructure
- Never hard-code cloud credentials in Terraform / K8s manifests / Dockerfiles.
- IAM: flag `Action: "*"` or `Resource: "*"`.
- Docker: flag images running as root unless explicitly confirmed.
- K8s secrets: use External Secrets Operator or Vault, not plain Secrets for sensitive values.
