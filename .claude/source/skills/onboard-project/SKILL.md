# Onboard project skill

## Trigger
Invoked via `/onboard-project`, at start of work on unfamiliar codebase,
or auto-triggered when no CLAUDE.md exists in the project root.

## Protocol

### Step 1 — Scan
```bash
find . -maxdepth 4 -not -path '*/node_modules/*' -not -path '*/.git/*' \
  -not -path '*/vendor/*' -not -path '*/__pycache__/*' \
  -not -path '*/.terraform/*' -not -path '*/dist/*' \
  -not -path '*/build/*' | head -100

# Package manifest (whichever exists)
cat package.json 2>/dev/null || cat go.mod 2>/dev/null || \
  cat pyproject.toml 2>/dev/null || cat composer.json 2>/dev/null || \
  cat pom.xml 2>/dev/null | head -50

# Existing AI instructions
cat README.md 2>/dev/null | head -80
cat CONTRIBUTING.md 2>/dev/null | head -40
cat AGENTS.md 2>/dev/null || cat .cursorrules 2>/dev/null
```

### Step 2 — Read key files
- Entry point (main.go / index.ts / app.py / bootstrap/app.php / etc.)
- 2-3 core domain files (not test, not config, not generated)
- DB schema or entity definitions
- Route/handler registration

### Step 3 — Identify commands
Check: Makefile, package.json scripts, justfile, Taskfile, README commands section.

### Step 4 — Check Jira/Notion if available
Use MCP to pull any linked project documentation or active sprint context.

### Step 5 — Write CLAUDE.md

Save to `./CLAUDE.md`:
```markdown
# <Project name>

## What this does
<2-3 sentences>

## Tech stack
- Language: ...  Framework: ...  DB: ...

## Structure
<key dirs and what lives there — 5-8 entries max>

## Commands
- Install: `...`   Dev: `...`   Test: `...`   Lint: `...`
- Migrations: `...`   Build: `...`

## Architecture
<key decisions, non-obvious patterns>

## Conventions
<naming, file placement, patterns used consistently>

## Gotchas
<things that trip up new engineers>

## Current focus
<what is actively being worked on — fill in manually or from Jira>
```

### Step 6 — Confirm
Show the brief, ask: "Anything missing or incorrect?" Update accordingly.
