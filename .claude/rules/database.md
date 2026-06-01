---
paths:
  - "**/migrations/**"
  - "**/models/**"
  - "**/entities/**"
  - "**/repositories/**"
  - "**/schema*"
  - "**/*.sql"
  - "**/prisma/**"
  - "**/drizzle/**"
  - "**/ecto/**"
---

# Database rules

## Schema design
- Primary keys: UUID v7 (time-ordered) or ULID for distributed. Auto-increment for internal lookup tables only.
- Soft deletes: `deleted_at TIMESTAMPTZ NULL` — not boolean. Include in indexes.
- Timestamps: `created_at`, `updated_at` on every table. Server-side defaults (`DEFAULT NOW()`).
- Never store arrays where a relation is the right model.
- JSON columns: only for truly schemaless data. Index JSON paths used in queries.
- Foreign keys: always with explicit `ON DELETE` action. Document the choice.
- Naming: `snake_case` for tables/columns. Tables plural. Junction tables: `table_a_table_b`.

## Indexes
- Index every foreign key column.
- Index every column used in `WHERE`, `ORDER BY`, or `JOIN ON` in common queries.
- Partial indexes for filtered queries (`WHERE deleted_at IS NULL`).
- Composite index column order: equality conditions first, range/sort last.
- Postgres: `CREATE INDEX CONCURRENTLY` always — no table lock.
- Regularly check `pg_stat_user_indexes` for unused indexes (bloat + write overhead).
- `EXPLAIN (ANALYZE, BUFFERS)` before committing any non-trivial query.

## Migrations
- Every migration must have a reversible `down` method. If not possible, document why.
- Never rename a column in-place → add new + backfill + remove old (3 deploys).
- Never drop column in same deploy as code removal → deploy code ignoring column → drop column.
- NOT NULL columns: add nullable → backfill → add constraint (3 deploys).
- Large table operations: use batched updates. Never `UPDATE table SET x = y` without WHERE.
- Postgres: use `ALTER TABLE ... ADD COLUMN` — it's instant for nullable columns with no default.
- Migration naming: `YYYYMMDDHHMMSS_description_of_change`.

## Queries
- No N+1 queries. Eager-load relations. Check query logs before shipping.
- `SELECT *` never in production queries. Explicit columns only.
- `LIMIT` on every query that could return unbounded rows.
- Transactions for any multi-step write that must be atomic.
- Read replicas for reporting/analytics queries — never on primary.
- Connection pooling: PgBouncer or equivalent. Never raw connections from app servers.
- Query timeout: set statement timeout per query type. No unbounded queries.

## Safety rules (hard blocks)
- NEVER write a migration with `DELETE` or `UPDATE` without a `WHERE` clause.
- NEVER suggest `DROP TABLE` or `DROP DATABASE` without explicit dry-run step.
- Flag any `ALTER TABLE` that could lock a large table in production.
- Always check row count before suggesting a destructive operation on a table.
