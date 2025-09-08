**A deadlock is a cycle in the lock wait graph; Postgres detects it after `deadlock_timeout` and aborts one transaction with SQLSTATE `40P01`.**

```sql
-- session 1                        -- session 2
BEGIN;                              BEGIN;
SELECT id FROM accounts             SELECT id FROM accounts
 WHERE id = 1 FOR UPDATE;            WHERE id = 2 FOR UPDATE;
SELECT id FROM accounts             SELECT id FROM accounts
 WHERE id = 2 FOR UPDATE;            WHERE id = 1 FOR UPDATE;
```

One session returns `ERROR: deadlock detected` with `DETAIL: Process 12345 waits for ShareLock on transaction 67890`, and `SELECT deadlocks FROM pg_stat_database WHERE datname = current_database();` increments by one. The same two sessions issuing the locks in ascending id order both commit.

A failure is both sessions blocked with no error: that is plain lock waiting, not a deadlock, and it means both transactions want the same lock rather than each other's.
