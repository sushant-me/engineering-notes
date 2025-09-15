The planner multiplies single-column selectivities unless extended statistics give it evidence that the columns are not independent.

```sql
CREATE STATISTICS s_addr (dependencies, ndistinct, mcv) ON city, country FROM addresses;
ANALYZE addresses;                             -- required: nothing is collected before this runs
ALTER STATISTICS s_addr SET STATISTICS 1000;   -- target size for the mcv list
SELECT statistics_name, dependencies, ndistinct FROM pg_stats_ext
  WHERE tablename = 'addresses';
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM addresses WHERE city='Berlin' AND country='DE';
-- dependencies fixes the AND estimate, ndistinct the GROUP BY row count, mcv the combinations
```

Gotchas: `CREATE STATISTICS` is metadata only, so until `ANALYZE` runs the planner ignores it, and a bulk load afterwards needs another `ANALYZE` before the estimates recover.
A dependency estimate combines the single-column estimates and can be no better than the strongest of them, so a stale statistic on one column keeps the pair estimate wrong.
