# index-verdict

Answers the only question that matters after adding an index: did the planner use it for this query? It runs `EXPLAIN (ANALYZE, BUFFERS)`, prints the plan, and reports whether the named index appears in it. `EXPLAIN ANALYZE` executes the statement, so point it at a `SELECT` or roll the write back.

Save this as `index-verdict.sh` and `chmod +x` it:

```bash
#!/usr/bin/env bash
set -euo pipefail
[ "${1:-}" = "-h" ] && { echo "usage: index-verdict.sh \"<query>\" <index_name>"; exit 0; }
[ $# -eq 2 ] || { echo "usage: index-verdict.sh \"<query>\" <index_name>" >&2; exit 2; }
plan=$(psql -X -qAt -c "EXPLAIN (ANALYZE, BUFFERS) $1")
printf '%s\n' "$plan"
grep -qw -- "$2" <<<"$plan" && echo "USED $2" || echo "NOT USED $2"
```

Then run it against a database whose connection defaults are set (or export `PGDATABASE`/`PGHOST`):

```console
$ ./index-verdict.sh "SELECT id FROM events WHERE tags @> ARRAY['prod']" idx_events_tags
Bitmap Heap Scan on events  (cost=12.05..16.32 rows=1 width=4) (actual time=0.031..0.033 rows=1 loops=1)
  Recheck Cond: (tags @> '{prod}'::text[])
  ->  Bitmap Index Scan on idx_events_tags  (cost=0.00..12.05 rows=1 width=0) (actual time=0.012..0.012 rows=1)
USED idx_events_tags
```

The same call against a predicate GIN cannot serve, such as `WHERE array_to_string(tags, ',') LIKE '%prod%'`, prints a `Seq Scan on events` plan and ends with `NOT USED idx_events_tags` - which is the answer that saves you from adding a second index that will never be chosen.

Limits: `grep -w` only proves the name occurs in the plan text, so an index used for a different predicate under the same name, or a plan that uses the index but is still slower than the sequential scan it replaced, both still report `USED`; judge with the `BUFFERS` line on production-sized data, and remember the tool executes the query it is given.
