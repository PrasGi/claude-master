# /summary

Summarize what was accomplished in this session. Useful at end of a work block,
before handing off, or before the context gets compacted.

## Steps

1. Gather session artifacts:
```bash
# Files changed this session
git diff --name-only HEAD 2>/dev/null | head -30

# Commits made this session
git log --since="4 hours ago" --author="$(git config user.name)" \
  --format="%h %s" --no-merges 2>/dev/null | head -20

# Current branch and status
git status -sb 2>/dev/null
```

2. Build a structured summary from conversation history + git data:

```markdown
## Session summary — <date> <time>

### What was done
- <concrete accomplishment with file/function ref>
- <concrete accomplishment>

### Files changed
- `<file>` — <what changed and why>
- `<file>` — <what changed and why>

### Commits
- `<hash>` — <message>

### In progress (not finished)
- <work started but not committed or verified>

### Next steps
- <clear next action>
- <clear next action>

### Decisions made
- <architectural or design decision worth recording>

### Open questions
- <anything unresolved that needs follow-up>
```

3. Ask: "Should I also save this to `.claude-session-summary.md` in the project?"
   If yes: write to file with timestamp prefix.

## Rules
- Be specific: file names, function names, ticket IDs. No vague "worked on auth stuff".
- Next steps must be actionable, not aspirational.
- If nothing was committed: note it explicitly — uncommitted work is at risk.
