# /adr

Create an Architecture Decision Record (ADR) for a technical decision.

## Steps

1. Check for existing ADR directory:
```bash
ls docs/adr/ 2>/dev/null || ls doc/adr/ 2>/dev/null || ls adr/ 2>/dev/null
```
If none exists: create `docs/adr/`.

2. Find next ADR number:
```bash
ls docs/adr/*.md 2>/dev/null | wc -l
```
Next number = count + 1, zero-padded to 4 digits (e.g. `0007`).

3. Ask the user (one message):
   - What decision was made?
   - What context led to this decision?
   - What alternatives were considered?
   - Any known downsides or open questions?

4. Write the ADR to `docs/adr/NNNN-<kebab-case-title>.md`:

```markdown
# ADR-NNNN: <Title>

**Date:** YYYY-MM-DD
**Status:** Accepted
**Deciders:** <names or team>

## Context

<What situation or problem led to this decision? What constraints existed?
What was the forcing function? Keep this factual, not opinionated.>

## Decision

<What was decided? State it clearly in one paragraph. Use active voice:
"We will use X" not "X was chosen".>

## Consequences

### Positive
- <benefit>
- <benefit>

### Negative
- <tradeoff or downside>
- <tradeoff or downside>

### Neutral
- <things that change but aren't clearly good or bad>

## Alternatives considered

### <Alternative 1>
<Why it was rejected in 1-2 sentences.>

### <Alternative 2>
<Why it was rejected.>

## References
- <link to relevant docs, issue, or PR>
```

5. Update any ADR index if one exists (`docs/adr/README.md`).

6. Suggest: `git add docs/adr/ && git commit -m "docs(adr): add ADR-NNNN <title>"`

## Rules
- ADRs are immutable once accepted. To supersede: create a new ADR and link back.
- Status options: Proposed | Accepted | Deprecated | Superseded by ADR-XXXX
- Write for a reader 2 years from now who has no context.
