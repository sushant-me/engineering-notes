1. **Bulk loading a table and querying it without `ANALYZE`.** The planner still describes the relation as small, so it prefers nested loops and underestimates rows.
   Symptom: a query that was instant on the empty table takes minutes right after the load, and `EXPLAIN` shows estimates wrong by orders of magnitude.
2. **Trusting a combination of per-column estimates.** Column statistics are gathered and applied independently, so `city` and `postcode` are treated as unrelated when they are not.
   Symptom: a selective two-column `WHERE` is estimated at a fraction of a row or at the whole table, and the plan flips to a sequential scan.
3. **Raising `default_statistics_target` globally.** Every column then costs more `ANALYZE` time and more `pg_statistic` rows, for columns nobody queries selectively.
   Symptom: autovacuum spends its budget on statistics while tables go unvacuumed, with no plan improvement on the queries that mattered.
4. **Running `SET STATISTICS` and expecting an immediate plan change.** The new target is read only by the next `ANALYZE` of that table.
   Symptom: the estimate is identical to before, and the plan does not move.
5. **Reading `n_distinct` as a plain count.** A negative value is a fraction of the row count, not a number of distinct values.
   Symptom: an estimate that is impossible for the table size, with a plan chosen on the strength of it.
