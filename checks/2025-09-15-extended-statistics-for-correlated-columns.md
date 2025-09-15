**The planner assumes columns are independent, so two correlated predicates give a row estimate that is the product of two selectivities unless an extended statistics object records the dependency.**

```sql
CREATE STATISTICS s_city_country (dependencies, ndistinct)
  ON city, country FROM addresses;
ANALYZE addresses;

SELECT s.stxname, s.stxkind, d.stxddependencies, d.stxndistinct
  FROM pg_statistic_ext s
  JOIN pg_statistic_ext_data d ON d.stxoid = s.oid
 WHERE s.stxname = 's_city_country';

EXPLAIN SELECT * FROM addresses WHERE city = 'Berlin' AND country = 'DE';
```

`stxkind` reads `{d,f}` and `stxddependencies` reads `{"city => country": 1.000000}`; the `EXPLAIN` row estimate for the pair now matches the single stronger predicate instead of the product, which is the whole point of the object.

A failure is `stxddependencies` NULL or the join returning no row: `CREATE STATISTICS` only declares the object, and nothing is collected until `ANALYZE` runs against the table afterwards.
