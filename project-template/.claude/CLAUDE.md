# <Project name>

## What this does
<2-3 sentences: product description and primary users>

## Tech stack
- Language: <TypeScript | Go | Python | PHP | Java+Kotlin>
- Framework: <Express | Fastify | Gin | FastAPI | Laravel | Spring Boot>
- Database: <PostgreSQL | MySQL | MongoDB> + <Redis for cache/queue>
- Infra: <Docker | K8s | AWS | GCP | Azure>
- Key libs: <list the non-obvious ones>

## Structure
```
src/
  api/          # HTTP handlers / route definitions
  domain/       # Business logic — zero framework imports here
  infra/        # DB, external APIs, queues, caches
  config/       # Env var validation and app config
tests/
  unit/         # Pure functions, domain logic
  integration/  # DB, HTTP clients with real deps
docs/
  adr/          # Architecture Decision Records
  openapi/      # API spec
```

## Commands
```bash
# Install
<command>

# Dev server
<command>

# Test (unit, fast)
<command>

# Test (all)
<command>

# Lint + typecheck
<command>

# Migrations
<command>

# Build
<command>
```

## Architecture decisions
- <Key decision: e.g. "Domain layer has zero framework imports — testable in isolation">
- <Key decision: e.g. "All writes go through the command bus in src/domain/commands/">
- <Key decision: e.g. "External API calls always go through src/infra/http-client.ts with retry + circuit breaker">

## Conventions
- Naming: <e.g. "files: kebab-case, classes: PascalCase, constants: SCREAMING_SNAKE">
- Error handling: <e.g. "Return Result<T, E> from domain layer. Throw only in HTTP handlers.">
- Config: <e.g. "All env vars validated at startup via src/config/index.ts">
- New features: <e.g. "Handler → Service → Repository. No skipping layers.">

## Environment variables
See `.env.example`. Required for local dev:
```
DATABASE_URL=postgresql://localhost:5432/<dbname>_dev
REDIS_URL=redis://localhost:6379
# Add others
```

## Gotchas
- <Thing that trips up new engineers>
- <Non-obvious ordering or startup requirement>
- <Known tech debt area to be aware of>

## Active work
- Sprint focus: <current feature area>
- Frozen areas (do not refactor without asking): <list>
- Jira project: <PROJECT-KEY>

## Rules active for this project
@.claude/rules/testing.md
<!-- Uncomment as needed: -->
<!-- @.claude/rules/api-design.md -->
<!-- @.claude/rules/database.md -->
