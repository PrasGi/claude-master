#!/usr/bin/env bash
# PostToolUse — scan written files for secrets.
set -euo pipefail

INPUT=$(cat)

FILE=$(echo "$INPUT" | python3 -c "
import sys, json
d = json.load(sys.stdin)
t = d.get('tool_name', '')
i = d.get('tool_input', {})
if t in ('Write','Edit','MultiEdit','str_replace_based_edit_tool','create_file'):
    print(i.get('file_path', i.get('path', '')))
" 2>/dev/null || echo "")

[[ -z "$FILE" || ! -f "$FILE" ]] && exit 0

# Skip example/template files
echo "$FILE" | grep -qE '\.(example|sample|template|stub|test|spec)' && exit 0
echo "$FILE" | grep -qE '(example_|_example|_sample|sample_)' && exit 0
echo "$FILE" | grep -q '__tests__' && exit 0

FINDINGS=()
chk() { grep -qE "$2" "$FILE" 2>/dev/null && FINDINGS+=("$1"); }

chk "AWS Access Key"        'AKIA[0-9A-Z]{16}'
chk "AWS Secret"            '[A-Za-z0-9+/]{40}'
chk "GitHub Token"          'gh[pso]_[A-Za-z0-9]{36,}'
chk "OpenAI Key"            'sk-[A-Za-z0-9]{48}'
chk "Anthropic Key"         'sk-ant-[A-Za-z0-9\-_]{80,}'
chk "Stripe Live Key"       'sk_live_[0-9a-zA-Z]{24,}'
chk "Private Key Block"     'BEGIN .{0,10}PRIVATE KEY'
chk "DB URL with creds"     '(postgres|mysql|mongodb)://[^:]+:[^@]+@'
chk "GCP Service Account"   '"type":\s*"service_account"'
chk "Generic password="     '(?i)(password|passwd)\s*[:=]\s*["\x27][^"\x27]{8,}'
chk "Generic secret="       '(?i)(secret|api_key|apikey)\s*[:=]\s*["\x27][^"\x27]{8,}'
chk "Bearer token hardcoded" '(?i)Bearer\s+[A-Za-z0-9\-_\.]{40,}'

if [[ ${#FINDINGS[@]} -gt 0 ]]; then
  echo "SECURITY BLOCK: Potential secret(s) detected in $FILE"
  printf '  - %s\n' "${FINDINGS[@]}"
  echo ""
  echo "Remove the secret, use an env var or secret manager instead."
  echo "If this is a test fixture, rename the file with .example or .test in the extension."
  exit 2
fi

exit 0
