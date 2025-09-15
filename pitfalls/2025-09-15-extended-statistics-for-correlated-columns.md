1. Creating the statistics object without analysing. The definition exists but holds no data until `ANALYZE` runs on the table.
   Symptom: `pg_statistic_ext` has the row while `pg_statistic_ext_data` has none, and the `EXPLAIN` estimate is unchanged.
2. Expecting `dependencies` to fix correlated-but-independent columns. It records functional dependency, not mere correlation.
   Symptom: the estimate is still orders of magnitude out after the object is in place.
3. Omitting `ndistinct` for a grouped query. Row estimates for `GROUP BY` over the column pair come from the `ndistinct` kind, not from dependencies.
   Symptom: `EXPLAIN` predicts a handful of groups where the query actually returns thousands.
4. Treating it as an index. Extended statistics change the planner's row estimate only; they constrain nothing and enable no access path.
   Symptom: the plan for the slow query is identical after the object is created, because the real problem was the scan, not the estimate.
5. Applying a function to the column in the predicate. The object is built on the plain columns, so `lower(city) = 'berlin'` is outside it.
   Symptom: the estimate stays wrong for the expression form and is correct for the plain form of the same query.
