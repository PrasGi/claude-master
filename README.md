# claude-master

Source of truth untuk semua konfigurasi Claude Code.

## Konsep arsitektur

```
~/.claude/
├── skills/
│   └── om-setup-project/     ← SATU-SATUNYA skill yang exposed global
│
├── source/                   ← Storage template — tidak langsung dipanggil Claude
│   ├── skills/               ← 14 skills (dipakai oleh om-setup-project saat copy)
│   ├── commands/             ← 8 commands
│   ├── agents/               ← 3 agents
│   ├── hooks/                ← 7 hook scripts
│   ├── rules/                ← 11 language/domain rules
│   └── output-styles/        ← style definitions
│
├── rules/always/             ← Selalu load setiap sesi (3 rules)
│   ├── communication.md
│   ├── security.md
│   └── git.md
│
└── hooks/                    ← Aktif global (7 hooks)
    ├── session-start.sh
    ├── pre-tool-guard.sh
    ├── post-secret-scan.sh
    ├── post-lint.sh
    ├── post-test-runner.sh
    ├── pre-compact.sh
    └── stop-notify.sh
```

**Di project yang sudah di-setup:**
```
project/.claude/
├── skills/
│   ├── om-pr-review/         ← semua dengan prefix om-
│   ├── om-debug-session/
│   └── ...
├── commands/
│   ├── om-commit.md
│   ├── om-check.md
│   └── ...
└── ...
```

---

## Setup awal (sekali saja)

```bash
git clone <repo-url> ~/claude-master
bash ~/claude-master/setup-master.sh
```

---

## Setup project baru

Dari dalam Claude Code, di **project mana saja**:

```
/om-setup-project
```

Claude akan:
1. Cek apakah project sudah punya `.claude/` (hindari duplikat)
2. Tanya lokasi project (jika belum disebutkan)
3. Tanya konfigurasi secara interaktif: stack, domain, MCP, agents, hooks
4. Preview rencana setup — tunggu konfirmasi
5. Copy dari `~/.claude/source/` ke project target
6. Kasih prefix `om-` ke semua skills dan commands
7. Generate settings.json, .mcp.json, .gitignore

---

## Skills & commands yang tersedia di project (setelah setup)

Semua dengan prefix `/om-`:

| Skill | Fungsi |
|---|---|
| `/om-pr-review` | Code review terstruktur |
| `/om-debug-session` | Debugging hypothesis-driven |
| `/om-refactor` | Refactoring aman dengan rencana dulu |
| `/om-write-tests` | Generate tests |
| `/om-write-docs` | Docstrings, README, OpenAPI, ADR |
| `/om-db-migration` | Zero-downtime migration |
| `/om-perf-audit` | Performance audit |
| `/om-security-audit` | OWASP review |
| `/om-onboard-project` | Analisis codebase, generate CLAUDE.md |
| `/om-explain-code` | Penjelasan kode sesuai audience |
| `/om-api-scaffold` | Scaffold resource API lengkap |
| `/om-standup` | Generate standup dari git + Jira |
| `/om-incident-response` | Mode krisis |
| `/om-style-session` | Override gaya output sesi ini |

| Command | Fungsi |
|---|---|
| `/om-commit` | Tulis conventional commit |
| `/om-changelog` | Generate changelog |
| `/om-check` | Pre-commit gate (lint+test+security) |
| `/om-explain-error` | Diagnosa error |
| `/om-adr` | Buat Architecture Decision Record |
| `/om-ticket` | Buat Jira ticket |
| `/om-cost` | Lihat session cost |
| `/om-summary` | Ringkasan session |

---

## Hooks global (aktif di semua project)

| Event | Hook | Efek |
|---|---|---|
| SessionStart | session-start.sh | Git context + last session cost |
| PreToolUse(Bash) | pre-tool-guard.sh | Block destructive commands |
| PostToolUse(Write) | post-secret-scan.sh | Scan secrets |
| PostToolUse(Write) | post-lint.sh | Auto-lint sesuai bahasa |
| PostToolUse(Write) | post-test-runner.sh | Run relevant tests |
| PreCompact | pre-compact.sh | Save state sebelum compact |
| Stop | stop-notify.sh | Notifikasi + log cost |

---

## Update

```bash
cd ~/claude-master && git pull
bash setup-master.sh
```
