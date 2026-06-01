# /cost

Show current session cost, token usage, and historical cost summary.

## Steps

1. Display current session stats (Claude Code provides these via /usage):
   - Tokens used this session (input + output + cache)
   - Estimated cost this session

2. Read the session log for historical data:
```bash
tail -20 ~/.claude-session-log.jsonl 2>/dev/null | python3 -c "
import sys, json
lines = [json.loads(l) for l in sys.stdin if l.strip()]
total = sum(s.get('cost_usd', 0) for s in lines)
sessions = len(lines)
avg = total / sessions if sessions else 0
print(f'Sessions logged: {sessions}')
print(f'Total cost: \${total:.3f}')
print(f'Average per session: \${avg:.3f}')
if lines:
    print(f'Last session: {lines[-1][\"ts\"][:16]} | \${lines[-1].get(\"cost_usd\", 0):.3f} | {lines[-1].get(\"turns\", 0)} turns')
"
```

3. Output a clean summary:
```
## Session cost

Current session: $X.XXX (N turns)

Historical (last 20 sessions):
  Total: $X.XX
  Average: $X.XX per session
  Most recent: YYYY-MM-DD — $X.XX (N turns)
```

4. If cost is high (>$1 for a session): suggest `/compact` to reduce context
   and lower costs for the rest of the session.

## Rules
- Show numbers rounded to 3 decimal places.
- Don't editorialize about whether cost is "reasonable" unless asked.
- If log file doesn't exist: show current session only, note log isn't set up.
