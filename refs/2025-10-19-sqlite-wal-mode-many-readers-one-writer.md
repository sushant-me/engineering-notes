Where this is settled:

- SQLite documentation, "Write-Ahead Logging" (sqlite.org/wal.html) — settles reader/writer concurrency, the single-writer serialisation, checkpointing, `wal_autocheckpoint`, `journal_size_limit`, and the warning about shared-memory support on network filesystems.
- SQLite documentation, "PRAGMA Statements" — the exact names and accepted values used in the example: `journal_mode=WAL`, `synchronous=NORMAL`, `busy_timeout`, `wal_checkpoint(TRUNCATE)`.
- SQLite documentation, "Atomic Commit In SQLite" — settles what each `synchronous` level actually guarantees at commit, in rollback-journal mode and in WAL mode.
- SQLite documentation, "How To Corrupt An SQLite Database File" — the canonical list that includes running WAL on a network filesystem and copying a database without its WAL file.
- `man 2 fsync` — settles the OS-level durability guarantee the `synchronous` trade-off is expressed against.
