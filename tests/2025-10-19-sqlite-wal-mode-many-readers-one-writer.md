Asserts that in WAL mode a reader can query while another connection holds an open `BEGIN IMMEDIATE` write transaction, and that it sees the last committed snapshot instead of failing with `SQLITE_BUSY`.

```python
#!/usr/bin/env python3
import os, sqlite3, tempfile
db = os.path.join(tempfile.mkdtemp(), "t.db")
w = sqlite3.connect(db, isolation_level=None)
assert w.execute("PRAGMA journal_mode=WAL").fetchone()[0] == "wal"
w.execute("CREATE TABLE t(id INTEGER PRIMARY KEY, v TEXT)"); w.execute("BEGIN IMMEDIATE")
w.execute("INSERT INTO t(v) VALUES ('uncommitted')")
r = sqlite3.connect(db, isolation_level=None, timeout=2.0)
n = r.execute("SELECT count(*) FROM t").fetchone()[0]   # must not raise
assert n == 0, f"reader saw {n} rows, expected the pre-commit snapshot"
w.execute("COMMIT")
assert r.execute("SELECT count(*) FROM t").fetchone()[0] == 1
```

Environment: Python 3 whose `sqlite3` module links SQLite 3.7.0 or newer (WAL was introduced in 3.7.0), on a local filesystem - the `-shm` file WAL depends on is not reliable on NFS or SMB.
