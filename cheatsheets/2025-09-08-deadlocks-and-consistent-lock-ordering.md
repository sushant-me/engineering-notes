Postgres resolves a deadlock by aborting one transaction; the fix is a lock order, not a retry loop.

| item | value |
|---|---|
| error | `ERROR: deadlock detected`, SQLSTATE `40P01` |
| detection delay | `deadlock_timeout`, default `1s` |
| see current waiters | `SELECT * FROM pg_locks WHERE NOT granted;` |
| log long waits | `SET log_lock_waits = on;` then read the server log |
| count aborts | `SELECT deadlocks FROM pg_stat_database WHERE datname = current_database();` |
| predictable order | `SELECT id FROM t WHERE id IN (2,5) ORDER BY id FOR UPDATE;` (`LockRows` above `Sort`) |
| do not queue | `FOR UPDATE NOWAIT` raises `55P03` (lock_not_available) instead of waiting |
| skip contended rows | `FOR UPDATE SKIP LOCKED`, for queue workers only |

Gotchas: `deadlock_timeout` does not prevent deadlocks, it only delays the check, so raising it makes detection slower without removing the cycle. `SKIP LOCKED` is not a fix for lock ordering: it silently returns fewer rows than the query matches, so it is only correct where a skipped row is legitimately not your work.
