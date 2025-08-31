**A partial index is only used when the planner can prove the query predicate implies the index predicate, so wrapping the filtered column in a function silently turns the index back into a full scan.**

```python
python3 - <<'PY'
import sqlite3
c = sqlite3.connect(":memory:")
c.execute("CREATE TABLE orders (id INTEGER PRIMARY KEY, status TEXT, created_at TEXT)")
c.executemany("INSERT INTO orders VALUES (?,?,?)", [(i, "open" if i%50==0 else "closed", "2025-08-01") for i in range(5000)])
c.execute("CREATE INDEX idx_open ON orders(created_at) WHERE status='open'")
for q in ("SELECT id FROM orders WHERE status='open' AND created_at>'2025-07-01'",
          "SELECT id FROM orders WHERE lower(status)='open' AND created_at>'2025-07-01'"):
    print(q[:34], "->", [r[3] for r in c.execute("EXPLAIN QUERY PLAN "+q)])
PY
```
The first query's plan detail reads `SEARCH orders USING COVERING INDEX idx_open (created_at>?)` while the second reads `SCAN orders`, and the same split appears under Postgres `EXPLAIN` as `Index Scan using idx_orders_open_created` against `Seq Scan on orders`.
Failure looks like every plan reading the base table with no reference to the partial index — the predicate did not reproduce the index's `WHERE` clause, so the index is maintained on every write and read by nothing.
