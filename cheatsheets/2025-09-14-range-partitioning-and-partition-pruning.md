Range partitioning splits one logical table into physical tables by key range, and the planner prunes the partitions a query's key predicate cannot match.

```sql
CREATE TABLE events (id bigint, created_at timestamptz NOT NULL)
  PARTITION BY RANGE (created_at);
CREATE TABLE events_2025_09 PARTITION OF events
  FOR VALUES FROM ('2025-09-01') TO ('2025-10-01');   -- upper bound is exclusive
CREATE TABLE events_default PARTITION OF events DEFAULT;

EXPLAIN (ANALYZE) SELECT count(*) FROM events
 WHERE created_at >= '2025-09-01' AND created_at < '2025-10-01';
\d+ events                    -- psql: partition list, bounds and sizes
```

- Pruning needs a direct comparison on the partition key: `created_at >= $1` prunes, `date_trunc('month', created_at) = $1` does not.
- `enable_partition_pruning` is on by default; turning it off is how you prove pruning is what changed the plan.
- A unique constraint must include the partition key, so `UNIQUE(id)` alone is rejected.
- A `DEFAULT` partition catches rows no range matches and is scanned whenever a range has no partition of its own.

Gotcha: `ATTACH PARTITION` takes an ACCESS EXCLUSIVE lock and validates every row unless a matching CHECK constraint already proves the bound.
