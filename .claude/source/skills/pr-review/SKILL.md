# PR review skill

## Trigger
Invoked via `/pr-review` or "review this PR", "review this diff".

## Protocol

### Step 1 — Get the diff
If not provided: `git diff main...HEAD` or `git diff --staged`.
If GitHub MCP available: fetch PR via MCP for richer context (description, comments).

### Step 2 — Review dimensions (in priority order)

**Correctness** — Logic errors, null dereference, race conditions, unhandled edge cases.
**Security** — Apply security.md rules. SQL injection, XSS, auth bypass, secret exposure.
**Performance** — N+1 queries, missing indexes, blocking I/O, unnecessary allocations.
**Maintainability** — Follows existing patterns? Functions >100 lines? Test coverage?
**Nits** — Style, naming. Mark `[nit]` — never blocking.

### Step 3 — Output format
```
## Code review — <branch or PR title>

### Summary
<2-3 sentences: what the change does and overall impression>

### Blocking (must fix before merge)
- [file.ts:42] <issue> → <fix>

### Non-blocking (should fix)
- [file.ts:88] <issue> → <suggestion>

### Nits
- [file.ts:12] [nit] <minor suggestion>

### Questions
- <anything needing clarification from the author>

### Verdict: Approve | Request changes | Needs discussion
```

### Rules
- Cite file:line for every finding.
- Explain why each issue matters, not just what it is.
- For large diffs (>500 lines): focus on security + blocking correctness, sample the rest.
- Use GitHub MCP to post the review as a PR comment if available.
