---
paths:
  - "**/*.test.*"
  - "**/*.spec.*"
  - "**/test_*.py"
  - "**/*_test.go"
  - "**/tests/**"
  - "**/test/**"
  - "**/__tests__/**"
---

# Testing conventions — <Project name>

<!-- Inherits global baseline from ~/.claude/rules/testing.md
     Override or extend only what's specific to this project. -->

## Test framework
- <Vitest | Jest | pytest | go test | Pest | PHPUnit | JUnit5>

## Commands
```bash
# Unit (fast — run often)
<command>

# Full suite
<command>

# Single file
<command>

# Coverage report
<command>
```

## Coverage targets
- Domain layer (`src/domain/`): ≥ 90%
- HTTP handlers (`src/api/`): ≥ 75%
- Infrastructure (`src/infra/`): integration tests, not unit

## Project-specific conventions
- <e.g. "Use the UserFactory from tests/factories/user.factory.ts for all user fixtures">
- <e.g. "Integration tests require Docker to be running — see tests/README.md">
- <e.g. "Snapshot tests are banned — use explicit assertions">

## Test data / factories
- Factory location: `<path>`
- DB cleanup strategy: `<transaction rollback | truncate | drop+recreate>`

## What NOT to test in this project
- <e.g. "Don't test Laravel framework code — trust the framework">
- <e.g. "Generated GraphQL types are not tested — they're derived">
