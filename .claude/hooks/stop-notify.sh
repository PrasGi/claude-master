#!/usr/bin/env bash
# Stop hook — notify + log cost when Claude finishes.
set -euo pipefail

INPUT=$(cat)

MSG=$(echo "$INPUT" | python3 -c "
import sys, json
d = json.load(sys.stdin)
turns = d.get('num_turns', 0)
cost = d.get('cost_usd', 0)
reason = d.get('stop_reason', 'done')
cost_str = f' | \${cost:.3f}' if cost else ''
print(f'Done ({turns} turns{cost_str})')
" 2>/dev/null || echo "Done")

# macOS
command -v osascript &>/dev/null && \
  osascript -e "display notification \"$MSG\" with title \"Claude Code\" sound name \"Glass\"" 2>/dev/null || true

# Linux
command -v notify-send &>/dev/null && \
  notify-send "Claude Code" "$MSG" --icon=terminal 2>/dev/null || true

# Terminal bell fallback
printf '\a'

# Cost log
LOG="$HOME/.claude-session-log.jsonl"
echo "$INPUT" | python3 -c "
import sys, json, datetime
d = json.load(sys.stdin)
log = {
  'ts': datetime.datetime.utcnow().isoformat(),
  'project': d.get('cwd', ''),
  'turns': d.get('num_turns', 0),
  'cost_usd': round(d.get('cost_usd', 0), 4),
  'stop_reason': d.get('stop_reason', ''),
}
print(json.dumps(log))
" >> "$LOG" 2>/dev/null || true

exit 0
