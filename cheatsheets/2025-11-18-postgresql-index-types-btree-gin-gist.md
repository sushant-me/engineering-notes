btree is the default and handles equality, ranges and ordering; GIN indexes composite values, GiST handles geometry, ranges and proximity - and the final answer always comes from `EXPLAIN (ANALYZE, BUFFERS)`.

| Type | Use for | Operators | Create |
|---|---|---|---|
| btree | equality, ranges, `ORDER BY`, unique constraints | `= < <= > >= BETWEEN IN` | `CREATE INDEX ON t (c);` or `... (c DESC NULLS LAST)` |
| hash | equality only, no ordering, no multicolumn | `=` | `CREATE INDEX ON t USING hash (c);` |
| GIN | arrays, `jsonb`, `tsvector`, `pg_trgm` composite values | `@> <@ && ? ?\| ?& @@` | `CREATE INDEX ON t USING gin (tags);` |
| GiST | geometry, ranges, nearest-neighbour ordering, exclusion constraints | `&& @> <@ <-> <<` | `CREATE INDEX ON t USING gist (geom);` |
| BRIN | very large tables whose rows are physically ordered (append-only time series) | `= < >` over block ranges | `CREATE INDEX ON t USING brin (created_at);` |
| SP-GiST | non-balanced structures: points, quad-trees, radix trees | `<< >> <->` | `CREATE INDEX ON t USING spgist (p);` |

- An index existing does not mean it is used: a seq scan is often correct on a small or low-selectivity table, and a non-sargable predicate such as `WHERE lower(name) = 'x'` cannot use a plain btree index at all.
- GIN only answers the operators of its operator class - `jsonb_path_ops` is smaller but drops `?`, `?|` and `?&` - and it cannot return ordered results; `CREATE INDEX CONCURRENTLY` avoids the write lock but can leave an INVALID index that queries ignore until it is dropped and rebuilt.
