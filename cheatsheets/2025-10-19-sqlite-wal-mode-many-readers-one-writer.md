WAL mode lets any number of readers run concurrently with one writer; write transactions still serialise against each other.

| Task | Statement |
|---|---|
| Switch the database to WAL (persisted in the header) | `PRAGMA journal_mode = WAL;` |
| Durability/latency trade-off | `PRAGMA synchronous = NORMAL;` |
| Wait instead of failing with `SQLITE_BUSY` | `PRAGMA busy_timeout = 5000;` |
| Inspect the current settings | `PRAGMA journal_mode;` / `PRAGMA synchronous;` |
| Checkpoint now | `PRAGMA wal_checkpoint(PASSIVE\|FULL\|RESTART\|TRUNCATE);` |
| Auto-checkpoint threshold (pages, 0 disables) | `PRAGMA wal_autocheckpoint = 1000;` |
| Cap the WAL file after the next checkpoint (bytes) | `PRAGMA journal_size_limit = 67108864;` |
| From the shell | `sqlite3 app.db 'PRAGMA journal_mode; PRAGMA wal_checkpoint(TRUNCATE);'` |

- WAL needs shared memory (`-wal` plus `-shm` and mmap), so it does not work on NFS, SMB or many FUSE mounts: keep the database and both side files on local disk.
- `journal_mode = WAL` cannot be changed inside a transaction, and a long-running reader pins its snapshot so checkpointing cannot advance: `wal_checkpoint(TRUNCATE)` reports `busy` in its first output column and the WAL keeps growing.
