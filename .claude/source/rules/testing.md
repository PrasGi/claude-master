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

# Testing rules (global baseline)

## Philosophy
- Tests document behavior, not implementation.
- Test names: "does X when Y" — readable as a sentence.
- One behavior per test. Multiple assertions are fine if they verify the same behavior.
- Tests must be deterministic. No random data without a fixed seed. No time dependency without mocking.
- No shared mutable state between tests.

## Coverage targets (defaults — override per project)
- Domain/business logic: ≥ 90%
- HTTP handlers / controllers: ≥ 75%
- Infrastructure adapters (DB, HTTP clients): ≥ 60% or covered by integration tests
- UI components: ≥ 70% on interaction logic, not style

## Test pyramid
- Unit (fast, many): pure functions, domain logic, no I/O.
- Integration (medium): real DB (test container / schema), no external APIs.
- E2E (few, critical paths): full stack, real browser or API client.
- Never replace unit tests with E2E — both have different failure modes.

## Mocking discipline
- Mock at the boundary: DB client, HTTP client, filesystem, clock, external queues.
- Never mock internal implementation details — tests break on refactor.
- Prefer fakes over mocks for complex dependencies (in-memory DB, fake queue).
- Stub external services, never call production APIs in tests.

## Arrange–Act–Assert
Every test follows AAA:
1. Arrange: set up preconditions (fixtures, mocks, seed data).
2. Act: call the thing under test.
3. Assert: verify outcome. Fail with a clear message.

## Test data
- Factories over fixtures for DB records — composable and explicit.
- Minimal data: only the fields relevant to the test scenario.
- Never depend on test execution order for data state.
- Clean up after integration tests — or use transactions rolled back per test.

## What to test
- Happy path.
- Error paths (invalid input, missing data, dependency failure).
- Edge cases (empty, null, max value, concurrent writes, idempotency).
- Authorization (authenticated but no permission → 403, not 404).
- Never test: private implementation details, framework code, third-party libs.
