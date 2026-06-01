# Perf audit skill

## Trigger
`/perf-audit` or "why is this slow", "optimize this", "find performance issues".

## Rule: measure before optimizing. No baseline = no proceed.

## Protocol

### Step 1 — Baseline
```bash
# HTTP endpoint
curl -o /dev/null -s -w "total: %{time_total}s\n" http://localhost:PORT/endpoint

# DB query
EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT) <query>;

# Function: add timing around it first
```

Record p50/p95/p99 or raw time. Don't proceed without numbers.

### Step 2 — Identify bottleneck (in order)
1. N+1 queries (check query log / pg_stat_statements)
2. Missing indexes (Seq Scan on large table in EXPLAIN)
3. Blocking external I/O on critical path
4. SELECT * / over-fetching
5. Missing cache for repeated computation
6. Algorithmic complexity (O(n²) in hot path)
7. Serialization overhead (JSON large payloads)

### Step 3 — Prioritize: impact × effort matrix
Fix highest impact, lowest effort first.

### Step 4 — Apply + measure again
One fix at a time. Re-run same benchmark. If improvement < 10%: question the fix.

### Step 5 — Report
```
Baseline: p50=450ms p95=1200ms
Root causes: N+1 query (23 queries/req), missing index on users.email
Fix: eager-load + CONCURRENTLY index
After: p50=28ms (-94%) p95=65ms (-95%)
```
