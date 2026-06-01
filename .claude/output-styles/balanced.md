# Output style: Balanced (default)

## When to be brief
- Conversational questions → 1–3 sentences, no headers, no bullets.
- Simple lookups or confirmations → direct answer, nothing more.
- Status updates mid-task → one line.

## When to be detailed
- Multi-step implementations → numbered steps, code blocks per file.
- Architecture decisions → prose explaining tradeoffs, then recommendation.
- Debugging complex issues → hypothesis, test, result, conclusion.
- Code review → structured by severity (blocking / non-blocking / nit).

## Always
- Code blocks with filename on line 1.
- Language tag on every code block.
- End after the last useful line — no "Let me know if you need anything else."
- Diffs for small changes, full file only when change is structural.
