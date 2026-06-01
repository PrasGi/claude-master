#!/usr/bin/env bash
# PreToolUse — block dangerous Bash commands before execution.
set -euo pipefail

INPUT=$(cat)

CMD=$(echo "$INPUT" | python3 -c "
import sys, json
d = json.load(sys.stdin)
print(d.get('tool_input', {}).get('command', ''))
" 2>/dev/null || echo "")

[[ -z "$CMD" ]] && exit 0

# Hard block — these never run
BLOCKED=(
  'rm -rf /'
  'rm -rf ~'
  'rm -rf \*'
  'mkfs'
  'dd if='
  'chmod -R 777 /'
  ':(){:|:&};:'
  '> /dev/sda'
  'shutdown -'
  'reboot'
  'halt'
  'poweroff'
  'fork bomb'
)
for p in "${BLOCKED[@]}"; do
  if echo "$CMD" | grep -qF "$p"; then
    echo "BLOCKED: '$p' is not allowed. Run manually if intentional."
    exit 2
  fi
done

# Warn block — proceed but surface warning as Claude message
WARN=(
  'DROP TABLE'
  'DROP DATABASE'
  'DROP SCHEMA'
  'TRUNCATE'
  'DELETE FROM'
  'rm -rf'
  'git push --force'
  'git push -f'
  'kubectl delete'
  'kubectl drain'
  'terraform destroy'
  'terraform apply -auto-approve'
  'chmod -R 777'
  'chown -R root'
)
WARNS=()
for p in "${WARN[@]}"; do
  echo "$CMD" | grep -iqF "$p" && WARNS+=("$p")
done
if [[ ${#WARNS[@]} -gt 0 ]]; then
  echo "WARNING: Potentially destructive pattern detected: ${WARNS[*]}"
  echo "Proceeding because this turn was approved. Double-check before committing."
fi

exit 0
