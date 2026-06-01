# Write tests skill

## Trigger
Invoked via `/write-tests` or "write tests for this", "add tests",
"test coverage for [file/function]".

## What this skill does
Writes tests for existing code. Lighter than the test-writer subagent —
invoked inline without spawning a new agent.

## Protocol

### Step 1 — Read the source
Read the target file(s) fully before writing a single test.
Identify: public API surface, side effects, dependencies, error paths.

### Step 2 — Plan the test cases
List them before writing code:
```
Test plan for UserService.createUser():
1. [happy] creates user with valid input, returns user with ID
2. [error] throws/returns error when email already exists
3. [error] throws/returns error when email is invalid format
4. [edge] handles unicode in name fields
5. [edge] trims whitespace from email before saving
```

Show the plan, wait for feedback if >5 tests.

### Step 3 — Write tests

Framework selection (auto-detect from project):
- TypeScript: Vitest (preferred) → Jest
- Python: pytest
- Go: stdlib testing + testify
- PHP: Pest → PHPUnit
- Java/Kotlin: JUnit 5 + MockK/Mockito

Test quality checklist:
- [ ] Descriptive test name: "returns 404 when user does not exist"
- [ ] AAA structure: Arrange → Act → Assert
- [ ] One behavior per test (multiple assertions OK for same behavior)
- [ ] External deps mocked at the boundary
- [ ] No hardcoded IDs or timestamps — use factories or `Date.now()`
- [ ] Error cases: test both the error type and message where meaningful

### Step 4 — Run and verify
```bash
<detected test command for this file>
```
Fix failures before reporting complete.

### Step 5 — Report
```
Tests written: X
Passed: X
Coverage added: [files covered]
Not covered (and why): [if any]
```
