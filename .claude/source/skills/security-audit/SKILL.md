# Security audit skill

## Trigger
`/security-audit` or "check for security issues", "is this code safe".

## Protocol

### Step 1 — Automated scan
```bash
npm audit --audit-level=moderate   # Node
pip-audit                          # Python
govulncheck ./...                  # Go
composer audit                     # PHP
```

### Step 2 — Manual checklist

**Auth & authz**
- [ ] Passwords: bcrypt/argon2 (not MD5/SHA1)
- [ ] JWT: alg check + expiry + signature verification
- [ ] IDOR: no authorization bypass via param manipulation
- [ ] Sessions: invalidated on logout
- [ ] Rate limiting on login / reset endpoints

**Input handling**
- [ ] All user input validated and sanitized
- [ ] Parameterized queries (no string concat in SQL)
- [ ] File uploads: type + size validation, no execution
- [ ] Redirects: validated against allowlist

**Output**
- [ ] HTML escaped (XSS prevention)
- [ ] Content-Type headers correct
- [ ] No secrets in logs or error responses

**API**
- [ ] CORS: explicit allowlist (no *)
- [ ] HTTPS enforced / HSTS header
- [ ] Rate limiting on all public endpoints

**Infra**
- [ ] No root containers
- [ ] Secrets in env vars / secret manager
- [ ] Least-privilege IAM
- [ ] Network policies

### Step 3 — Report
```
## Security audit

### Critical (fix before deploy)
- [file:line] Issue → Risk → Fix

### High
...

### Medium / Low
...

### Dependencies
<npm/pip/go audit output summary>

Verdict: Deploy [ ] Yes  [ ] No
```

Use Jira MCP to create tickets for critical/high findings if available.
