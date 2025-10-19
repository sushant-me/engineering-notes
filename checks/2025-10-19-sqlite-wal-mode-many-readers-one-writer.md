**In WAL mode a reader is never blocked by the writer: a read transaction keeps its snapshot while another connection commits, and only the commit itself takes the write lock.**

```bash
cd "$(mktemp -d)"
python3 - <<'PY'
import sqlite3
s = sqlite3.connect("w.db"); print("mode:", s.execute("PRAGMA journal_mode=WAL").fetchone()[0])
s.execute("CREATE TABLE t(x)"); s.execute("INSERT INTO t VALUES (1)"); s.commit()
w = sqlite3.connect("w.db", timeout=2); r = sqlite3.connect("w.db", timeout=2)
r.execute("BEGIN"); print("reader sees:", r.execute("SELECT count(*) FROM t").fetchone()[0])
w.execute("INSERT INTO t VALUES (2)"); w.commit()
print("same reader snapshot:", r.execute("SELECT count(*) FROM t").fetchone()[0])
r.rollback(); print("new read:", r.execute("SELECT count(*) FROM t").fetchone()[0])
PY
```

Expected output: `mode: wal`, then `reader sees: 1`, then `same reader snapshot: 1` even though the writer committed in between, then `new read: 2`, which is the snapshot isolation the note describes - the writer was never blocked and the reader never saw a torn state.

A failure looks like `sqlite3.OperationalError: database is locked` on the insert: the database is still in rollback-journal mode (check for the `-wal` and `-shm` files next to it), or it sits on NFS/SMB, where `-shm` shared memory does not work and WAL fails to engage.
