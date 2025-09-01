`ANALYZE` samples rows and writes per-column statistics into `pg_statistic`, readable as `pg_stats`; the planner's row estimates come from those numbers, not from the live table.

```sql
ALTER TABLE orders ALTER COLUMN customer_id SET STATISTICS 1000;  -- needs a re-ANALYZE
ANALYZE VERBOSE orders;
SELECT attname, null_frac, n_distinct, most_common_vals, correlation
  FROM pg_stats WHERE schemaname='public' AND tablename='orders';
SELECT last_analyze, last_autoanalyze, n_mod_since_analyze
  FROM pg_stat_user_tables WHERE relname='orders';
```

| column | what it settles |
|---|---|
| `n_distinct` | distinct values; a negative value is a fraction of the row count |
| `most_common_vals` / `most_common_freqs` | values tracked individually; anything absent is estimated from the residual average |
| `histogram_bounds` | bucket edges for the range estimate between the tracked values |
| `correlation` | physical versus logical ordering; near 1 makes index scans cheap |
| `default_statistics_target` | histogram buckets (100 by default), overridable per column |

Gotchas: statistics are per-column and treated as independent, so correlated columns such as `city` and `postcode` multiply two selectivities and can be off by orders of magnitude - `CREATE STATISTICS ... (dependencies)` is the fix. Raising a target also raises `ANALYZE` time and `pg_statistic` size for every column it applies to.
