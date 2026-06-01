# Explain code skill

## Trigger
`/explain-code` or "explain this code", "what does this do", "walk me through
this", "explain to a non-technical person".

## What this skill does
Explains code at the right level of abstraction for the audience.
Adapts depth and vocabulary based on context.

## Audience detection
- Default (no qualifier): assume senior engineer — full technical depth.
- "explain like I'm a junior": intermediate technical, define jargon, show analogies.
- "explain to non-technical" / "explain to a PM/designer/stakeholder": no code, only intent and impact.
- "explain to someone new to this codebase": technical but contextual — what, why, how it fits in the system.

## Protocol

### For technical audience
1. What it does in one sentence (the contract).
2. How it does it — walk through the key logic, not every line.
3. Why it's written this way — design decisions, tradeoffs.
4. Where it fits — what calls this, what it calls.
5. What could go wrong — error paths, edge cases, known limitations.

### For non-technical audience
1. What problem this solves in plain language.
2. What it does — one sentence analogy if helpful.
3. What happens if it fails — impact in user/business terms.
4. No code snippets. No jargon without definition.

### For junior engineers
1. Start with the what and why.
2. Explain each meaningful section with the code visible.
3. Define unfamiliar patterns (e.g. "this is a repository pattern, which means...").
4. Show a simplified mental model.
5. Point to related code they should also read.

### Format
- Prose preferred over bullets for explanations.
- Code snippets only for the specific parts being explained.
- If the code is long: explain the structure first, then drill into key sections.
