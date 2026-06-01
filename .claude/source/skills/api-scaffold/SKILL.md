# API scaffold skill

## Trigger
`/api-scaffold` or "scaffold an API for", "create a CRUD endpoint for",
"generate the boilerplate for a new resource".

## What this skill does
Generates a complete, production-ready API resource: handler, service, repository,
types, validation, tests, and OpenAPI spec entry. Adapts to the detected stack.

## Protocol

### Step 1 — Gather requirements
Ask (one message):
1. Resource name (singular, e.g. "Order")
2. Fields and types
3. Operations needed: List, Get, Create, Update, Delete (which ones?)
4. Authentication required? Authorization (who can access what)?
5. Any special business rules?

### Step 2 — Plan the files
Show what will be created before writing:
```
Files to create:
- src/api/handlers/order.handler.ts
- src/domain/order.service.ts
- src/infra/order.repository.ts
- src/domain/order.types.ts
- src/api/handlers/order.handler.test.ts
- docs/openapi/orders.yaml (appended to existing spec)
```
Wait for approval.

### Step 3 — Generate in this order
1. Types / domain model (no dependencies)
2. Repository (DB layer)
3. Service (business logic, calls repository)
4. Handler / controller (HTTP layer, calls service)
5. Validation schema
6. Tests (handler + service at minimum)
7. OpenAPI spec entry

### Quality checklist for each file
- [ ] Follows existing patterns in codebase (read similar files first)
- [ ] Input validation at handler boundary
- [ ] Error handling: typed errors, correct HTTP status codes
- [ ] Authorization check before data access
- [ ] No N+1 in list endpoints (pagination + eager-load)
- [ ] At least happy path + 401 + 404 + 422 tests
- [ ] OpenAPI entry matches implementation

### Step 4 — Wire up
Show where to register the new routes (do not assume — read the router file first).
