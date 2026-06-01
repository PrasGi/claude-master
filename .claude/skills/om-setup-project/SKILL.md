# om-setup-project

Skill untuk setup `.claude/` di sebuah project dari master source.
Hanya skill ini yang ada di `~/.claude/skills/` — semua lainnya ada di `~/.claude/source/`.

---

## Langkah 1 — Cek apakah sudah ada setup

Sebelum melakukan apapun, Claude harus cek apakah project target sudah punya `.claude/`:

```bash
# Deteksi project dir dari input user, atau tanya dulu
# Lalu cek:
ls <project-dir>/.claude/ 2>/dev/null && echo "EXISTS" || echo "CLEAN"
```

Jika sudah ada `.claude/`:
- Tampilkan isinya
- Tanya: "Project ini sudah punya .claude/. Mau update (tambah yang belum ada) atau reset (hapus dan mulai baru)?"
- Jika Update: skip file yang sudah ada, hanya tambah yang diminta
- Jika Reset: konfirmasi sekali lagi sebelum hapus

---

## Langkah 2 — Tanya lokasi project

Jika user tidak menyebut path di prompt-nya, tanya:

> "Di folder mana project-nya? (tulis path absolut atau relatif dari home, misal: ~/work/my-api atau /Users/nama/projects/my-app)"

Validasi:
```bash
test -d "<path>" && echo "OK" || echo "NOT_FOUND"
```

Jika tidak ditemukan: tanya ulang, jangan lanjut.

---

## Langkah 3 — Tanya konfigurasi (INTERACTIVE — gunakan elicitation)

Tanya semua dalam satu pesan, format pilihan yang jelas:

```
Saya akan setup .claude/ di <path>. Jawab beberapa pertanyaan:

1. Tech stack apa yang dipakai? (boleh pilih lebih dari satu)
   a) TypeScript / Node.js
   b) Go
   c) Python
   d) PHP
   e) Java / Kotlin
   f) Lainnya (sebutkan)

2. Domain / konteks project?
   a) Backend API / microservices
   b) Frontend / fullstack
   c) DevOps / infra
   d) Data / ML pipeline
   e) Mobile
   f) Campuran (sebutkan)

3. MCP servers yang aktif di workflow ini?
   a) GitHub
   b) Jira / Atlassian
   c) Slack
   d) Notion
   e) Figma
   f) Database (direct SQL)
   g) Tidak ada

4. Agents yang dibutuhkan?
   a) code-reviewer (read-only reviewer)
   b) test-writer (specialist nulis tests)
   c) devops-specialist (infra only)
   d) domain-expert (isi manual nanti)
   e) Semua
   f) Tidak ada

5. Hooks yang ingin diaktifkan?
   a) Semua (recommended)
   b) Hanya guard + secret scan (minimal)
   c) Pilih manual nanti

6. Ada nama project dan Jira project key?
   (misal: "Payment Service, PAY")
   Atau skip jika belum ada.
```

Parse jawaban user dan lanjut ke Langkah 4.

---

## Langkah 4 — Tampilkan preview dan minta konfirmasi

Sebelum menulis file apapun, tampilkan rencana:

```
Preview setup untuk <project-name> di <path>:

📁 .claude/
├── CLAUDE.md              ← project brief template
├── CLAUDE.local.md        ← personal overrides (gitignored)
├── settings.json          ← permissions + hooks
├── settings.local.json    ← local env vars (gitignored)
├── rules/
│   ├── testing.md         ← test conventions
│   ├── typescript.md      ← dari stack pilihan
│   └── api-design.md      ← dari domain pilihan
├── skills/
│   ├── om-pr-review/      ← prefix om-
│   ├── om-debug-session/
│   └── ...
├── commands/
│   ├── om-commit.md
│   ├── om-check.md
│   └── ...
├── agents/
│   └── code-reviewer.md
└── hooks/
    ├── pre-tool-guard.sh
    └── ...
📄 .mcp.json               ← MCP template (edit URL & auth)

File yang akan di-gitignore:
  .claude/CLAUDE.local.md
  .claude/settings.local.json

Lanjut? (ya/tidak)
```

Tunggu konfirmasi. Jika tidak: tanya apa yang mau diubah.

---

## Langkah 5 — Execute setup

Source location: `~/.claude/source/`

### 5a. Buat struktur direktori
```bash
mkdir -p <project>/.claude/{rules,skills,commands,agents,hooks}
```

### 5b. Copy CLAUDE.md template
```bash
cp ~/.claude/source/rules/../../../project-template/.claude/CLAUDE.md <project>/.claude/CLAUDE.md
```
Lalu substitusi placeholder: nama project, tech stack, Jira key (jika ada).

### 5c. Copy file-file personal (gitignored)
```bash
cp project-template/.claude/CLAUDE.local.md <project>/.claude/CLAUDE.local.md
cp project-template/.claude/settings.local.json <project>/.claude/settings.local.json
```

### 5d. Copy rules berdasarkan pilihan stack + domain
Map stack → rule file:
- TypeScript → `typescript.md`
- Go → `golang.md`
- Python → `python.md`
- PHP → `php.md`
- Java/Kotlin → `java-kotlin.md`
- Frontend/fullstack → `frontend.md`
- DevOps/infra → `devops.md`
- Backend API → `api-design.md`
- DB usage → `database.md`
- Data/ML → `data-ml.md`

```bash
cp ~/.claude/source/rules/<rule>.md <project>/.claude/rules/<rule>.md
```

Selalu copy `testing.md` dari project-template (bukan source/).

### 5e. Copy skills dengan prefix `om-`
Copy **semua** skills dari source yang relevan ke `.claude/skills/om-<name>/`:
```bash
for skill in pr-review debug-session refactor write-tests write-docs \
             db-migration perf-audit security-audit onboard-project \
             explain-code api-scaffold standup incident-response style-session; do
  mkdir -p <project>/.claude/skills/om-$skill
  cp ~/.claude/source/skills/$skill/SKILL.md <project>/.claude/skills/om-$skill/SKILL.md
  # Update internal references: /skill-name → /om-skill-name
  sed -i 's|`/\(pr-review\|debug-session\|refactor\|write-tests\|write-docs\|db-migration\|perf-audit\|security-audit\|onboard-project\|explain-code\|api-scaffold\|standup\|incident-response\|style-session\)`|`/om-\1`|g' \
    <project>/.claude/skills/om-$skill/SKILL.md
done
```

### 5f. Copy commands dengan prefix `om-`
```bash
for cmd in commit changelog check explain-error adr ticket cost summary; do
  # Rename file ke om-<name>.md
  cp ~/.claude/source/commands/$cmd.md <project>/.claude/commands/om-$cmd.md
done
```

### 5g. Copy agents berdasarkan pilihan
```bash
cp ~/.claude/source/agents/<agent>.md <project>/.claude/agents/<agent>.md
# domain-expert: dari project-template (bukan source/)
```

### 5h. Copy hooks berdasarkan pilihan
```bash
# Semua atau minimal
cp ~/.claude/source/hooks/<hook>.sh <project>/.claude/hooks/
chmod +x <project>/.claude/hooks/*.sh
```

### 5i. Generate settings.json
Buat settings.json dengan permissions sesuai stack dan hooks yang terpilih:
```json
{
  "$schema": "https://json.schemastore.org/claude-code-settings.json",
  "permissions": { "allow": [...], "deny": [...] },
  "hooks": { ... }
}
```

### 5j. Copy .mcp.json jika ada MCP yang dipilih
Filter hanya server yang dipilih user.

### 5k. Setup .gitignore
```bash
# Tambahkan ke .gitignore jika belum ada
echo ".claude/settings.local.json" >> <project>/.gitignore
echo ".claude/CLAUDE.local.md" >> <project>/.gitignore
```

---

## Langkah 6 — Verifikasi dan laporan

```bash
find <project>/.claude -type f | sort
```

Tampilkan tree hasil setup, lalu:

```
✅ Setup selesai di <path>

Langkah selanjutnya:
1. Edit .claude/CLAUDE.md — isi project details (atau jalankan /om-onboard-project)
2. Edit .claude/CLAUDE.local.md — tambah URL lokal dan personal notes
3. Edit .claude/settings.local.json — tambah env vars development
4. Jika ada .mcp.json: isi URL dan auth tiap server
5. Commit: git add .claude/ && git commit -m "chore: add claude code config"

Skills tersedia di project ini (prefix /om-):
  /om-pr-review  /om-debug-session  /om-refactor  /om-write-tests
  /om-standup    /om-check          /om-commit     /om-explain-error
  ... (lihat .claude/skills/ dan .claude/commands/ untuk lengkapnya)
```

---

## Rules

- **Selalu cek duplikat** sebelum mulai — jangan overwrite tanpa konfirmasi.
- **Jangan buat file** sebelum user konfirmasi di Langkah 4.
- **Selalu kasih prefix `om-`** pada semua skills dan commands di project.
- Jika path tidak valid: tanya ulang, jangan guess.
- Jika user jawab tidak lengkap di Langkah 3: tanya lagi hanya yang belum dijawab.
- Update internal cross-references antar skill setelah rename (misal skill A yang memanggil `/pr-review` diupdate ke `/om-pr-review`).
