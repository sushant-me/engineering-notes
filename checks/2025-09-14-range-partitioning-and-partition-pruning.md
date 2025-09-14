**Pruning happens when the planner can compare the partition key directly against a constant, so a plan that names one partition proves the predicate is usable.**

```sql
CREATE TABLE events (id bigint, created_at timestamptz NOT NULL)
  PARTITION BY RANGE (created_at);
CREATE TABLE events_2025_09 PARTITION OF events
  FOR VALUES FROM ('2025-09-01') TO ('2025-10-01');
CREATE TABLE events_2025_10 PARTITION OF events
  FOR VALUES FROM ('2025-10-01') TO ('2025-11-01');
EXPLAIN SELECT count(*) FROM events
 WHERE created_at >= '2025-09-01' AND created_at < '2025-09-08';
```

The plan is `Aggregate -> Append -> Seq Scan on events_2025_09` with no mention of `events_2025_10`; `\d+ events` confirms both partitions exist, so the second was skipped by the planner rather than absent.

A failure is an `Append` over every partition, or `Subplans Removed: 0` where a count was expected: the key is wrapped in an expression such as `date_trunc('month', created_at) = '2025-09-01'`, compared to a non-constant, or cast to a different type than the partition key.
