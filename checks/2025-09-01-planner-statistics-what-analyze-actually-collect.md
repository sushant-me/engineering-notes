**`ANALYZE` samples the table and writes per-column distribution facts into `pg_statistic`, which the planner reads through the `pg_stats` view.**

```sql
ALTER TABLE orders ALTER COLUMN customer_id SET STATISTICS 1000;
ANALYZE orders;

SELECT attstattarget FROM pg_attribute
 WHERE attrelid = 'orders'::regclass AND attname = 'customer_id';

SELECT attname, null_frac, n_distinct, most_common_vals
  FROM pg_stats WHERE tablename = 'orders' AND attname = 'customer_id';
```

`attstattarget` reads `1000`; `-1` means the column still inherits `default_statistics_target` (100), so the `SET STATISTICS` did not take effect. `most_common_vals` lists the values the planner tracks individually, and a negative `n_distinct` means the distinct count is assumed to grow in proportion to the row count.

A failure is the `pg_stats` query returning no row for that column: the table has never been analysed or the column was added after the last `ANALYZE`, so equality selectivity falls back to the built-in 0.005 default and the estimates are guesswork.
