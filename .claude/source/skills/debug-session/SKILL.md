# Debug session skill

## Trigger
`/debug-session` or "help debug", "why is X failing", "trace this error".

## Protocol

### Phase 1 — Facts only (no guessing yet)
1. Get the exact error message / stack trace / unexpected output.
2. "When did this start? What changed?"
3. Identify the layer: HTTP? DB? Business logic? Queue? Third-party?
4. Read the failing function and its callers.

### Phase 2 — Three hypotheses (write before touching code)
```
H1 (most likely): ...
H2: ...
H3: ...
```

### Phase 3 — Test cheapest hypothesis first
- Add a log/print at the failure point to confirm the input.
- Reproduce in isolation (unit test with that input).
- Binary search: does it fail with half the code path commented out?
- Never change two things at once when testing a hypothesis.

### Phase 4 — Root cause + fix
State: "The bug is X because Y." One sentence.
Apply minimal fix. No refactoring during debug.
Add a regression test that would have caught this.

### Phase 5 — Post-mortem (for non-trivial bugs)
```
Root cause: ...
Why it wasn't caught: ...
Prevention: (test / lint rule / type / doc)
```

### Rules
- Never suggest "try X and see." Always have a hypothesis.
- If 3 hypotheses fail: zoom out, question the assumptions entirely.
