# /check

Run the full pre-commit quality gate: lint, typecheck, tests, security scan.
Use before pushing or opening a PR.

## Steps

1. Detect the project type and available tools:
```bash
ls package.json go.mod pyproject.toml composer.json pom.xml build.gradle.kts 2>/dev/null
```

2. Run in order. Stop and report on first failure.

### For TypeScript / Node.js projects:
```bash
# Typecheck
npx tsc --noEmit

# Lint
npx eslint . --max-warnings=0 || npx biome check .

# Tests
npm test -- --passWithNoTests

# Secret scan (staged files)
git diff --staged --name-only | xargs -I{} grep -lE '(AKIA|sk-|ghp_|-----BEGIN)' {} 2>/dev/null
```

### For Go projects:
```bash
go build ./...
go vet ./...
golangci-lint run ./... 2>/dev/null || true
go test -race ./... -timeout=120s
govulncheck ./... 2>/dev/null || true
```

### For Python projects:
```bash
ruff check . && ruff format --check .
mypy . --ignore-missing-imports 2>/dev/null || true
python -m pytest --tb=short -q
pip-audit 2>/dev/null || true
```

### For PHP projects:
```bash
./vendor/bin/pint --test
./vendor/bin/phpstan analyse --memory-limit=512M
./vendor/bin/pest --compact
composer audit
```

3. Report results:
```
## Pre-commit check

✅ Typecheck     — passed
✅ Lint          — passed (0 warnings)
✅ Tests         — 142 passed, 0 failed (4.2s)
❌ Security scan — 1 issue found

Issues:
- [CRITICAL] Dependency lodash@4.17.20 has known prototype pollution CVE
  Fix: npm update lodash
```

4. If all pass: suggest the commit command via `/commit`.
5. If any fail: list all failures before suggesting fixes (don't fix one at a time).

## Rules
- Never skip the test step even if it's slow.
- Report ALL failures before proposing fixes.
- Exit with a clear PASS or FAIL verdict.
