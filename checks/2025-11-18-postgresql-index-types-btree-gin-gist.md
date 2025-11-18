**An index only counts if the planner uses it: `EXPLAIN (ANALYZE, BUFFERS)` is the ground truth, and a GIN index serves `tags @> ARRAY[...]` while an equivalent string comparison on the same column cannot use it at all.**

```bash
psql -X -q -v ON_ERROR_STOP=1 "${DATABASE_URL:-postgresql:///postgres}" <<'SQL'
CREATE TEMP TABLE events (id int, tags text[]);
INSERT INTO events SELECT g, ARRAY[CASE WHEN g = 7 THEN 'prod' ELSE 'dev' END] FROM generate_series(1, 50000) g;
CREATE INDEX ON events USING gin (tags);
ANALYZE events;
EXPLAIN (ANALYZE, BUFFERS) SELECT id FROM events WHERE tags @> ARRAY['prod'];
EXPLAIN (ANALYZE, BUFFERS) SELECT id FROM events WHERE array_to_string(tags, ',') LIKE '%prod%';
SQL
```

Expected output: the first plan contains `Bitmap Index Scan on events_tags_idx` returning about one row, and the second starts with `Seq Scan on events` because `array_to_string(tags, ...)` is not a member of the column's GIN operator class, so no index can answer it; the table is TEMP, so nothing survives the psql session.

A failure looks like a Seq Scan on the first statement too: the table is still small enough that the planner prefers a scan (add rows, then `ANALYZE`), or the predicate is not one of the opclass's operators - confirm with `\d+ events` and `SELECT opcname FROM pg_opclass WHERE opcname = 'array_ops'`.
