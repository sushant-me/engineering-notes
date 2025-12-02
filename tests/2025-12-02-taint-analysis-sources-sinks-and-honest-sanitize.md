Asserts that only a sanitiser matching the sink's grammar cuts a flow: HTML-escaping changes the value and leaves the SQL unsound, while a bound parameter carries the same bytes as data.

```python
python3 - <<'PY'
import sqlite3, html, sys
c = sqlite3.connect(":memory:"); c.execute("CREATE TABLE t (name TEXT)")
q = "alice' OR 1=1 --"; c.executemany("INSERT INTO t VALUES (?)", [("alice",), ("bob",), (q,)])
n = lambda s: len(c.execute(s).fetchall()); q1 = lambda *a: c.execute(*a).fetchall()
bad = [m for m, b in [("interpolation did not inject", n(f"SELECT name FROM t WHERE name='{q}'") <= 1), ("html.escape cut the SQL flow", n(f"SELECT name FROM t WHERE name='{html.escape(q)}'") != 0), ("bound parameter did not return the literal", q1("SELECT name FROM t WHERE name=?", (q,)) != [(q,)])] if b]
print("FAIL:", bad) if bad else print("OK: only the bound parameter treats the input as data")
sys.exit(1 if bad else 0)
PY
```

Needs Python 3 with the bundled `sqlite3` and `html` modules and an in-memory database; it writes no files and uses no network.
