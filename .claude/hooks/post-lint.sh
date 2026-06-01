#!/usr/bin/env bash
# PostToolUse — run linter after file edits, language-aware.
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
ROOT=$(git rev-parse --show-toplevel 2>/dev/null || dirname "$FILE")

run() {
  local label="$1"; shift
  if eval "$@" 2>&1; then
    echo "[lint:$label] ok"
  else
    echo "[lint:$label] FAILED — fix before committing"
    exit 2
  fi
}

case "$EXT" in
  ts|tsx|mts|cts)
    if [[ -f "$ROOT/biome.json" ]] || [[ -f "$ROOT/biome.jsonc" ]]; then
      run biome "biome check --write '$FILE' 2>&1"
    elif [[ -f "$ROOT/package.json" ]]; then
      grep -q '"eslint"' "$ROOT/package.json" 2>/dev/null && \
        run eslint "cd '$ROOT' && npx eslint '$FILE' --fix --quiet 2>&1"
      grep -q '"prettier"' "$ROOT/package.json" 2>/dev/null && \
        run prettier "npx prettier --write '$FILE' 2>&1"
    fi
    ;;
  go)
    run gofmt  "gofmt -w '$FILE'"
    command -v goimports &>/dev/null && run goimports "goimports -w '$FILE' 2>&1"
    command -v golangci-lint &>/dev/null && \
      run golangci-lint "cd '$ROOT' && golangci-lint run --fix '$FILE' 2>&1"
    ;;
  py|pyi)
    command -v ruff &>/dev/null && \
      run ruff-lint "ruff check --fix '$FILE' 2>&1" && \
      run ruff-fmt  "ruff format '$FILE' 2>&1"
    [[ ! $(command -v ruff) ]] && command -v black &>/dev/null && run black "black '$FILE' 2>&1"
    command -v mypy &>/dev/null && [[ -f "$ROOT/pyproject.toml" ]] && \
      run mypy "cd '$ROOT' && mypy '$FILE' --ignore-missing-imports 2>&1"
    ;;
  php)
    [[ -f "$ROOT/vendor/bin/pint" ]] && run pint "cd '$ROOT' && ./vendor/bin/pint '$FILE' 2>&1"
    [[ ! -f "$ROOT/vendor/bin/pint" ]] && command -v php-cs-fixer &>/dev/null && \
      run php-cs-fixer "php-cs-fixer fix '$FILE' 2>&1"
    command -v phpstan &>/dev/null && [[ -f "$ROOT/phpstan.neon" ]] && \
      run phpstan "cd '$ROOT' && phpstan analyse '$FILE' --memory-limit=256M 2>&1"
    ;;
  kt|kts)
    command -v ktlint &>/dev/null && run ktlint "ktlint --format '$FILE' 2>&1"
    ;;
  java)
    command -v google-java-format &>/dev/null && \
      run google-java-format "google-java-format --replace '$FILE' 2>&1"
    ;;
  tf|hcl)
    command -v terraform &>/dev/null && run terraform-fmt "terraform fmt '$FILE' 2>&1"
    command -v tflint &>/dev/null && run tflint "tflint '$FILE' 2>&1"
    ;;
  yaml|yml)
    command -v yamllint &>/dev/null && run yamllint "yamllint -d relaxed '$FILE' 2>&1"
    ;;
  json)
    python3 -m json.tool "$FILE" > /dev/null && echo "[lint:json] valid" || \
      { echo "[lint:json] invalid JSON"; exit 2; }
    ;;
  sh|bash)
    command -v shellcheck &>/dev/null && run shellcheck "shellcheck '$FILE' 2>&1"
    ;;
esac

exit 0
