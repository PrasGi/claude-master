#!/usr/bin/env bash
# new-project.sh
# Scaffold .claude/ inside an existing project directory.
# Run from the project root.
#
# Usage:
#   bash /path/to/claude-master/new-project.sh [OPTIONS]
#
# Options:
#   --all                   Copy everything (all rules + agents + MCP template)
#   --minimal               CLAUDE.md + settings only (default)
#   --rules <list>          Comma-separated rules to copy
#                           Options: typescript, golang, python, php, java-kotlin,
#                                    frontend, devops, api-design, database, data-ml
#   --agents <list>         Comma-separated agents to copy
#                           Options: code-reviewer, test-writer, devops-specialist, domain-expert
#   --mcp                   Copy .mcp.json template
#   --help                  Show this help
#
# Examples:
#   bash new-project.sh --rules typescript,api-design,database --agents code-reviewer
#   bash new-project.sh --all
#   bash new-project.sh --rules golang --mcp

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MASTER=("$SCRIPT_DIR/.claude")
TPL="$SCRIPT_DIR/project-template/.claude"
TARGET="./.claude"

MODE="minimal"
RULES=()
AGENTS=()
MCP=false

# Parse args
while [[ $# -gt 0 ]]; do
  case $1 in
    --all)     MODE="all"; shift ;;
    --minimal) MODE="minimal"; shift ;;
    --mcp)     MCP=true; shift ;;
    --rules)   IFS=',' read -ra RULES <<< "$2"; shift 2 ;;
    --agents)  IFS=',' read -ra AGENTS <<< "$2"; shift 2 ;;
    --help|-h)
      sed -n '/^# Usage/,/^[^#]/p' "$0" | head -30
      exit 0 ;;
    *) echo "Unknown option: $1. Run with --help."; exit 1 ;;
  esac
done

# Safety check
if [[ ! -d ".git" ]]; then
  echo "WARNING: No .git found. Are you in a project root?"
  read -rp "Continue anyway? [y/N] " yn
  [[ "$yn" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 1; }
fi

echo "Scaffolding .claude/ in $(pwd)"
echo ""

# --all expands to everything
if [[ "$MODE" == "all" ]]; then
  RULES=(typescript golang python php java-kotlin frontend devops api-design database data-ml)
  AGENTS=(code-reviewer test-writer devops-specialist domain-expert)
  MCP=true
fi

# Create dirs
mkdir -p "$TARGET"/{rules,skills,agents,commands}

# Always: CLAUDE.md + both settings files
cp "$TPL/CLAUDE.md"              "$TARGET/CLAUDE.md"
cp "$TPL/settings.json"          "$TARGET/settings.json"
cp "$TPL/settings.local.json"    "$TARGET/settings.local.json"
cp "$TPL/CLAUDE.local.md"        "$TARGET/CLAUDE.local.md"
echo "  Core: CLAUDE.md, CLAUDE.local.md, settings.json, settings.local.json"

# Always: project testing rules template
cp "$TPL/rules/testing.md"       "$TARGET/rules/testing.md"
echo "  Rule: testing (project-level template)"

# Gitignore settings.local.json and CLAUDE.local.md
GITIGNORE=".gitignore"
for entry in ".claude/settings.local.json" ".claude/CLAUDE.local.md"; do
  if [[ -f "$GITIGNORE" ]]; then
    grep -qF "$entry" "$GITIGNORE" || echo "$entry" >> "$GITIGNORE"
  else
    echo "$entry" > "$GITIGNORE"
  fi
done
echo "  Gitignore: settings.local.json, CLAUDE.local.md added"

# Copy selected rules
if [[ ${#RULES[@]} -gt 0 ]]; then
  echo ""
  echo "  Rules:"
  for rule in "${RULES[@]}"; do
    src="${MASTER[0]}/rules/${rule}.md"
    if [[ -f "$src" ]]; then
      cp "$src" "$TARGET/rules/${rule}.md"
      echo "    + $rule"
    else
      echo "    ! $rule — not found at $src (skipped)"
    fi
  done
fi

# Copy selected agents
if [[ ${#AGENTS[@]} -gt 0 ]]; then
  echo ""
  echo "  Agents:"
  for agent in "${AGENTS[@]}"; do
    # Check project template first (domain-expert lives there), then global
    src_tpl="$TPL/agents/${agent}.md"
    src_global="${MASTER[0]}/agents/${agent}.md"
    if [[ -f "$src_tpl" ]]; then
      cp "$src_tpl" "$TARGET/agents/${agent}.md"
      echo "    + $agent (project template)"
    elif [[ -f "$src_global" ]]; then
      cp "$src_global" "$TARGET/agents/${agent}.md"
      echo "    + $agent"
    else
      echo "    ! $agent — not found (skipped)"
    fi
  done
fi

# MCP template
if [[ "$MCP" == true ]]; then
  cp "$SCRIPT_DIR/project-template/.mcp.json" "./.mcp.json"
  echo ""
  echo "  MCP: .mcp.json created (edit with your actual server URLs)"
fi

# Global skills reminder
echo ""
echo "  Global skills (available in all projects via ~/.claude/skills/):"
ls "${MASTER[0]}/skills/" 2>/dev/null | sed 's/^/    \//' || true

echo ""
echo "Done. Next steps:"
echo "  1. Edit .claude/CLAUDE.md — fill in project details."
echo "  2. Edit .claude/CLAUDE.local.md — add your local env URLs."
echo "  3. Edit .claude/settings.local.json — add env vars for dev."
echo "  4. If --mcp: edit .mcp.json with real server URLs and auth."
echo "  5. Run /onboard-project inside Claude Code to auto-analyze the codebase."
echo "  6. git add .claude/ .mcp.json .gitignore && git commit -m 'chore: add claude code config'"
