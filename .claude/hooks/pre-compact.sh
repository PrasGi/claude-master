#!/usr/bin/env bash
# PreCompact hook — save task state before context is compacted.
# Writes a .claude-compact-state.md in the project dir so Claude
# can re-orient after compaction.

set -euo pipefail

INPUT=$(cat)

PROJECT_DIR=$(echo "$INPUT" | python3 -c "
import sys, json
d = json.load(sys.stdin)
print(d.get('cwd', ''))
" 2>/dev/null || echo "")

[[ -z "$PROJECT_DIR" ]] && exit 0
cd "$PROJECT_DIR" 2>/dev/null || exit 0

STATE_FILE=".claude-compact-state.md"
TS=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Capture current git state
BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
STAGED=$(git diff --staged --stat 2>/dev/null | tail -1 || echo "none")
MODIFIED=$(git status --porcelain 2>/dev/null | grep -c '^ M\|^M ' || echo 0)

cat > "$STATE_FILE" <<EOF
# Compact state — $TS

## Git
- Branch: $BRANCH
- Staged: $STAGED
- Modified files: $MODIFIED

## What was in progress
<!-- Claude: update this with a 2-3 sentence summary of what we were doing -->

## Files touched this session
$(git diff --name-only HEAD 2>/dev/null | head -20 || echo "none")

## Next actions
<!-- Claude: list the next 2-3 steps that need to happen -->
EOF

echo "Compact state saved to $STATE_FILE — update the 'in progress' and 'next actions' sections."
exit 0
