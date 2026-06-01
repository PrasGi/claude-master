# /explain-error

Fast error diagnosis. Paste an error, get: what it means, why it happens,
how to fix it.

## Steps

1. Read the full error including stack trace (ask for it if only partial).

2. Output three sections, no fluff:

```
## What this error means
<1-2 sentences, plain language>

## Most likely causes
1. <most likely> — <why>
2. <second> — <why>
3. <third if relevant>

## How to fix
<specific steps, with code if needed>

## Quick diagnostic
<command to run to confirm the cause, if applicable>
```

3. If the error is in the current codebase: read the relevant file at the
   indicated line before responding. Don't guess blindly.

4. If the error involves a dependency: check if it's a known issue
   (common patterns from training data). Don't fabricate GitHub issues.

## Common error categories and what to look for

**Import/module errors** — wrong path, missing export, circular dependency.
**Type errors** — null/undefined access, type mismatch, missing generic arg.
**Runtime panics** — nil pointer (Go), unhandled promise rejection (JS), index out of range.
**DB errors** — constraint violation, deadlock, connection exhausted, timeout.
**HTTP errors** — CORS (check headers), 401 (check token), 403 (check permission), 422 (check request body).
**Build errors** — missing env var, version mismatch, missing dependency.
**Test failures** — assertion mismatch, flaky async, shared state, missing mock.

## Rules
- Never say "this could be many things" without ranking likelihood.
- If you need the file to give a good answer: read it first, then respond.
- Specific fix > general advice. "Add `null` check on line 42" > "Handle null values".
