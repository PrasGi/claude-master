#!/usr/bin/env bash
# PostToolUse — run tests relevant to the edited file.
set -euo pipefail

INPUT=$(cat)

FILE=$(echo "$INPUT" | python3 -c "
import sys, json
d = json.load(sys.stdin)
t = d.get('tool_name','')
i = d.get('tool_input',{})
if t in ('Write','Edit','MultiEdit','str_replace_based_edit_tool','create_file'):
    print(i.get('file_path', i.get('path','')))
" 2>/dev/null || echo "")

[[ -z "$FILE" || ! -f "$FILE" ]] && exit 0

EXT="${FILE##*.}"
BASE=$(basename "$FILE")
ROOT=$(git rev-parse --show-toplevel 2>/dev/null || dirname "$FILE")
DIR=$(dirname "$FILE")

IS_TEST=false
TEST_FILE=""

case "$EXT" in
  ts|tsx)
    if echo "$BASE" | grep -qE '\.(test|spec)\.(ts|tsx)$'; then
      IS_TEST=true; TEST_FILE="$FILE"
    else
      for candidate in "${FILE%.ts}.test.ts" "${FILE%.tsx}.test.tsx" \
                       "${FILE%.ts}.spec.ts" "${DIR}/__tests__/$(basename "${FILE%.ts}").test.ts"; do
        [[ -f "$candidate" ]] && { TEST_FILE="$candidate"; break; }
      done
    fi
    ;;
  py)
    if echo "$BASE" | grep -qE '^test_'; then
      IS_TEST=true; TEST_FILE="$FILE"
    else
      candidate="$(dirname "$FILE")/test_$(basename "$FILE")"
      [[ -f "$candidate" ]] && TEST_FILE="$candidate"
    fi
    ;;
  go)
    if echo "$BASE" | grep -qE '_test\.go$'; then
      IS_TEST=true; TEST_FILE="$FILE"
    else
      candidate="${FILE%.go}_test.go"
      [[ -f "$candidate" ]] && TEST_FILE="$candidate"
    fi
    ;;
  php)
    if echo "$BASE" | grep -qE 'Test\.php$'; then
      IS_TEST=true; TEST_FILE="$FILE"
    fi
    ;;
  kt|java)
    if echo "$BASE" | grep -qE 'Test\.(kt|java)$'; then
      IS_TEST=true; TEST_FILE="$FILE"
    fi
    ;;
esac

[[ "$IS_TEST" == false && -z "$TEST_FILE" ]] && exit 0

run_test() {
  local label="$1"; shift
  echo "[test:$label] running..."
  if eval "$@" 2>&1; then
    echo "[test:$label] PASSED"
  else
    echo "[test:$label] FAILED"
    exit 2
  fi
}

TARGET="${TEST_FILE:-$FILE}"

case "$EXT" in
  ts|tsx)
    if grep -q '"vitest"' "$ROOT/package.json" 2>/dev/null; then
      run_test vitest "cd '$ROOT' && npx vitest run '$TARGET' --reporter=verbose 2>&1"
    elif grep -q '"jest"' "$ROOT/package.json" 2>/dev/null; then
      run_test jest "cd '$ROOT' && npx jest '$TARGET' --no-coverage 2>&1"
    fi
    ;;
  py)
    run_test pytest "cd '$ROOT' && python -m pytest '$TARGET' -v --tb=short 2>&1"
    ;;
  go)
    PKG_DIR=$(dirname "$FILE")
    run_test go "cd '$PKG_DIR' && go test ./... -v -count=1 -race -timeout=60s 2>&1"
    ;;
  php)
    [[ -f "$ROOT/vendor/bin/pest" ]] && \
      run_test pest "cd '$ROOT' && ./vendor/bin/pest '$TARGET' --compact 2>&1"
    [[ ! -f "$ROOT/vendor/bin/pest" ]] && [[ -f "$ROOT/vendor/bin/phpunit" ]] && \
      run_test phpunit "cd '$ROOT' && ./vendor/bin/phpunit '$TARGET' 2>&1"
    ;;
  kt|java)
    [[ -f "$ROOT/gradlew" ]] && \
      run_test gradle "cd '$ROOT' && ./gradlew test --tests '*$(basename "${FILE%.*}")' 2>&1"
    ;;
esac

exit 0
