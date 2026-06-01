#!/usr/bin/env bash
# setup-master.sh
# Install master .claude/ ke ~/.claude/
# Jalankan sekali setelah clone: bash setup-master.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/.claude"
TARGET="$HOME/.claude"

echo "claude-master setup"
echo "==================="
echo "Source : $SRC"
echo "Target : $TARGET"
echo ""

# Backup existing
if [[ -d "$TARGET" ]]; then
  BACKUP="$HOME/.claude-backup-$(date +%Y%m%d-%H%M%S)"
  echo "Existing ~/.claude found — backup ke $BACKUP"
  cp -r "$TARGET" "$BACKUP"
  echo ""
fi

mkdir -p "$TARGET"
cp -r "$SRC/." "$TARGET/"

# Hooks executable
chmod +x "$TARGET"/hooks/*.sh
chmod +x "$TARGET"/source/hooks/*.sh
echo "Hooks   : executable"

# Session log
touch "$HOME/.claude-session-log.jsonl"
echo "Log     : ~/.claude-session-log.jsonl"

echo ""
echo "Struktur yang diinstall:"
echo ""
echo "~/.claude/"
echo "  skills/"
echo "    om-setup-project/   ← SATU-SATUNYA skill yang exposed global"
echo "  source/               ← storage template (tidak langsung dipanggil)"
echo "    skills/             $(ls "$TARGET/source/skills" | wc -l) skills"
echo "    commands/           $(ls "$TARGET/source/commands" | wc -l) commands"
echo "    agents/             $(ls "$TARGET/source/agents" | wc -l) agents"
echo "    hooks/              $(ls "$TARGET/source/hooks" | wc -l) hooks"
echo "    rules/              $(ls "$TARGET/source/rules" | wc -l) rules"
echo "  rules/always/         $(ls "$TARGET/rules/always" | wc -l) rules (selalu load)"
echo "  hooks/                $(ls "$TARGET/hooks" | wc -l) hooks (aktif global)"
echo ""
echo "Done. Cara pakai:"
echo "  Di project mana saja, ketik: /om-setup-project"
echo "  Claude akan tanya konfigurasi dan setup .claude/ di project tersebut."
