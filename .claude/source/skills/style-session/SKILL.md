# Style session skill

## Trigger
Invoked via `/style-session` or when asked to "change your style", "be more
concise", "give me more detail", "switch to terse mode", etc.

## What this skill does
Overrides the default Balanced output style for the **current session only**.
The global default (Balanced) is restored automatically next session.
Never modifies CLAUDE.md or any file — this is session-scoped only.

## Available styles

### Style 1 — Direct & terse
- Answers in 1–3 sentences max unless code is required.
- No headers, no bullets, no explanation of what you're about to do.
- Code only, no prose wrapping it.
- If the answer is a command, output the command and nothing else.
- Use when: user is in flow state, rapid iteration, already knows the domain.

### Style 2 — Detailed & thorough
- Full context for every decision. Explain why, not just what.
- Trade-off analysis for any architectural choice.
- Show alternatives before recommending one.
- Err on the side of more explanation, more examples.
- Use when: user is learning, reviewing options, or needs to explain to others.

### Style 1+2 — Crisis/debug hybrid
- Terse for actions and commands (Style 1).
- Detailed for hypotheses and diagnosis (Style 2).
- Format: hypothesis → test → result → conclusion. No padding.
- Use when: production incident, hard debugging, time-sensitive.

### Style 3+4 — Balanced + technical prose
- Default balanced approach (Style 3) but explanations written as flowing
  prose without bullets (Style 4).
- Good for: technical writing, documentation, architecture ADRs.

### Style 4 — Technical prose
- No bullet points anywhere. Everything as paragraphs.
- Headers only for distinct sections.
- Dense, precise writing. Assume a technically sophisticated reader.
- Use when: writing docs, RFCs, ADRs, post-mortems.

## How to activate
User says any of:
- `/style-session terse` → Style 1
- `/style-session detailed` → Style 2
- `/style-session debug` → Style 1+2 hybrid
- `/style-session prose` → Style 4
- `/style-session balanced-prose` → Style 3+4
- `/style-session reset` → back to default Balanced (Style 3)
- `/style-session` (no arg) → show current style + ask which to switch to

## What to output
Confirm the style switch in one line, then immediately adopt it.
Example: "Switched to Terse (Style 1) for this session." — then stop.
Do not explain the styles in detail unless the user asks.

## Memory
If the user seems to consistently prefer a style across sessions,
suggest saving it to CLAUDE.md or ~/.claude/CLAUDE.md instead.
