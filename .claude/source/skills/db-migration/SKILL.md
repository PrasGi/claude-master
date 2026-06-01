# DB migration skill

## Trigger
`/db-migration` or "create a migration", "add a column", "modify the schema".

## Protocol

### Step 1 — Understand
1. What table(s) affected? Row count? (`SELECT COUNT(*) FROM table`)
2. Additive / subtractive / modifying?
3. Write-heavy table in production?

### Step 2 — Expand/contract for zero-downtime
| Change | Safe approach |
|---|---|
| Add nullable column | Single migration |
| Add NOT NULL column | Add nullable → backfill → add constraint (3 deploys) |
| Rename column | Add new → dual-write → backfill → remove old |
| Remove column | Deploy ignoring column → drop column (2 deploys) |
| Index large table | `CREATE INDEX CONCURRENTLY` (Postgres) |
| Change column type | Add new → migrate data → swap |

### Step 3 — Write migration
Always: up + down + idempotency guards + batch size for large table updates.

```sql
-- Migration: <description>
-- Rows (estimated): <count>
-- Zero-downtime: yes|no — <reason>

-- UP
...

-- DOWN
...
```

### Step 4 — Index checklist
- [ ] FK columns indexed
- [ ] WHERE/ORDER BY columns indexed
- [ ] CONCURRENTLY for Postgres
- [ ] No duplicates

### Step 5 — Test rollback
Run up → verify → run down → run up again. Always.
