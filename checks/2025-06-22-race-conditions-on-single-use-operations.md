**A read-then-write check passes twice under concurrency; the same operation re-issued as a conditional update passes once, and that one-row difference is the whole bug.**

```bash
python3 - <<'PY'
import sqlite3, os
p = "/tmp/race-check.db"; os.path.exists(p) and os.remove(p)
c = sqlite3.connect(p); c.execute("CREATE TABLE coupons (code TEXT PRIMARY KEY, used_by TEXT)")
c.execute("INSERT INTO coupons VALUES ('SAVE10', NULL)"); c.commit(); c.close()
def conn(): return sqlite3.connect(p, isolation_level="DEFERRED")
a, b = conn(), conn()
print("pass the check:", a.execute("SELECT used_by FROM coupons WHERE code='SAVE10'").fetchone(),
      b.execute("SELECT used_by FROM coupons WHERE code='SAVE10'").fetchone())
for name, x in (("A", a), ("B", b)):
    try:
        x.execute("UPDATE coupons SET used_by=? WHERE code='SAVE10' AND used_by IS NULL", (name,)); x.commit(); print("winner:", name)
    except sqlite3.OperationalError as e:
        x.rollback(); print(name, "lost the write lock:", e)
a.close(); b.close()
PY
```

Both `SELECT` calls print `(None,)` before either `UPDATE` runs, then both print `winner:` — that is two requests passing one check. Wrap the winning update in an explicit transaction (`BEGIN IMMEDIATE`) and the second connection either gets `database is locked` or changes zero rows, leaving exactly one winner in the table.
Failure looks like two `winner:` lines with no rollback line, or a final row whose `used_by` was overwritten by the loser — the limit was not enforced atomically.
