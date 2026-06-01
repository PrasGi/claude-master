# /changelog

Generate a changelog from git history since the last tag (or a specified range).

## Steps

1. Find last tag and collect commits:
```bash
# Last tag
git describe --tags --abbrev=0 2>/dev/null || echo "none"

# Commits since last tag (or last 30 days if no tags)
git log $(git describe --tags --abbrev=0 2>/dev/null)..HEAD \
  --format="%h|%s|%an" --no-merges 2>/dev/null || \
git log --since="30 days ago" --format="%h|%s|%an" --no-merges
```

2. Group commits by Conventional Commits type:
   - `feat` → Features
   - `fix` → Bug Fixes
   - `perf` → Performance
   - `refactor` → Code Improvements (only if user-facing)
   - `docs` → Documentation
   - `BREAKING CHANGE` → ⚠️ Breaking Changes (always first)
   - Skip: `chore`, `test`, `ci`, `style` (internal, not user-facing)

3. Format as Keep a Changelog style:

```markdown
## [Unreleased] — YYYY-MM-DD

### ⚠️ Breaking Changes
- **feat(auth):** JWT tokens now expire after 1 hour (was 24 hours). Update clients accordingly. [`abc1234`]

### Features
- **feat(orders):** Add bulk order cancellation endpoint [`def5678`]
- **feat(users):** Email verification on signup [`ghi9012`]

### Bug Fixes
- **fix(payments):** Prevent double-charge on network timeout [`jkl3456`]

### Performance
- **perf(search):** Reduce p95 latency by 60% via query optimization [`mno7890`]
```

4. If GitHub MCP is available: fetch PR titles for richer descriptions.
   If Jira MCP is available: resolve ticket IDs to human-readable titles.

5. Ask: "Should I write this to CHANGELOG.md or just display it?"

## Rules
- Group, don't just list. One entry per feature, not per commit.
- Ticket IDs → link or include if available.
- User-facing language. Not "refactor OrderService" → "Improve order processing reliability".
- Omit internal commits (chore, test, ci) unless the user asks to include them.
