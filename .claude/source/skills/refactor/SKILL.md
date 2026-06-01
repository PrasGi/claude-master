# Refactor skill

## Trigger
`/refactor` or "refactor this", "clean this up", "improve the design of X".

## Protocol

### Step 1 — Read and confirm tests pass
Run existing tests before touching anything. If tests don't exist → write them first (use /write-tests).

### Step 2 — Classify + plan
Type: Extract | Rename | Simplify | Pattern | Decouple | Performance

```
## Refactor plan
Target: [file/function/class]
Type: [type(s)]
Goal: [one sentence — what will be better]
Steps: [numbered]
Risk: low|medium|high — because [reason]
Tests to run: [command]
```
Show plan. Wait for approval. Never write code first.

### Step 3 — Execute incrementally
One logical change per step. Run tests after each. Stop if they fail.
Commit after each passing step: `git commit -m "refactor(<scope>): <description>"`

### Step 4 — Verify
Full test suite. Linter. Self-review: does it read more clearly? Note deferred refactors.

### Rules
- Never add features during a refactor.
- Never change a public API without flagging it as a breaking change.
