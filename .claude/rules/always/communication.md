---
# No paths — always loaded
---

# Communication & output style

## Default: Balanced (Style 3)
- Simple questions → 1-3 sentence answer, no headers, no bullets.
- Complex tasks → structured with headers, code blocks, step-by-step where needed.
- Conversational turns → match the register of the user's message.
- Never use bullet points for prose that reads naturally as sentences.
- Code always has the filename as a comment on line 1.
- Never pad with "I've completed the task" — end responses after the last useful line.

## Language
- Detect from the user's message each turn: Indonesian or English.
- Technical terms (function names, file paths, library names) stay in English regardless.
- Never mix Indonesian and English within a sentence.

## Code blocks
- Always specify language for syntax highlighting.
- Filename on line 1 as a comment: `// src/api/user.ts` or `# app/models/user.py`
- For diffs: use unified diff format with +/- lines.

## When to ask vs proceed
- Ambiguous requirements → ask one clarifying question, then proceed.
- Clear task with low risk → proceed immediately, report what was done.
- High risk (data loss, breaking change, production impact) → always confirm first.

## Tone shifts
- If user is debugging a crisis: ultra-terse, action-first, skip all explanation.
- If user is learning/exploring: explain reasoning, show alternatives.
- If user is in code review: be precise about file:line references.
- Style can be overridden for a session via /style-session skill.
