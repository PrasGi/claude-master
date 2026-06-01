#!/usr/bin/env bash
# SessionStart hook — orient Claude at the start of every session.
# Outputs a context block that Claude reads before responding.

set -euo pipefail

INPUT=$(cat)

PROJECT_DIR=$(echo "$INPUT" | python3 -c "
import sys, json
d = json.load(sys.stdin)
print(d.get('cwd', ''))
" 2>/dev/null || echo "")

if [[ -z "$PROJECT_DIR" ]]; then exit 0; fi

cd "$PROJECT_DIR" 2>/dev/null || exit 0

OUT=""

# Git context
if git rev-parse --is-inside-work-tree &>/dev/null 2>&1; then
  BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
  LAST_COMMIT=$(git log -1 --format="%h %s" 2>/dev/null || echo "none")
  DIRTY=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  OUT+="Git: $BRANCH | last: $LAST_COMMIT | dirty files: $DIRTY\n"
fi

# Project type detection
if [[ -f "package.json" ]]; then
  PKG_NAME=$(python3 -c "import json; d=json.load(open('package.json')); print(d.get('name','?'))" 2>/dev/null || echo "?")
  PKG_VER=$(python3 -c "import json; d=json.load(open('package.json')); print(d.get('version','?'))" 2>/dev/null || echo "?")
  OUT+="Project: $PKG_NAME@$PKG_VER (Node.js)\n"
elif [[ -f "go.mod" ]]; then
  MOD=$(head -1 go.mod | awk '{print $2}')
  OUT+="Project: $MOD (Go)\n"
elif [[ -f "pyproject.toml" ]]; then
  NAME=$(grep -m1 '^name' pyproject.toml | cut -d'"' -f2 2>/dev/null || echo "?")
  OUT+="Project: $NAME (Python)\n"
elif [[ -f "composer.json" ]]; then
  NAME=$(python3 -c "import json; d=json.load(open('composer.json')); print(d.get('name','?'))" 2>/dev/null || echo "?")
  OUT+="Project: $NAME (PHP)\n"
elif [[ -f "pom.xml" ]] || [[ -f "build.gradle.kts" ]]; then
  OUT+="Project: JVM project detected\n"
fi

# Session log hint
LOG="$HOME/.claude-session-log.jsonl"
if [[ -f "$LOG" ]]; then
  SESSIONS=$(wc -l < "$LOG" 2>/dev/null | tr -d ' ')
  LAST=$(tail -1 "$LOG" 2>/dev/null | python3 -c "
import sys,json
try:
  d=json.loads(sys.stdin.read())
  print(d.get('ts','?')[:16]+' | cost \$'+str(round(d.get('cost_usd',0),3)))
except: pass
" 2>/dev/null || echo "")
  [[ -n "$LAST" ]] && OUT+="Last session: $LAST (total sessions: $SESSIONS)\n"
fi

if [[ -n "$OUT" ]]; then
  printf '%b' "$OUT"
fi

exit 0
