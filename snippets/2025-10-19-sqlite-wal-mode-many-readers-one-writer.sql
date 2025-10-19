# SQLite WAL mode: many readers, one writer (2025-10-19)

PRAGMA journal_mode = WAL;
PRAGMA synchronous = NORMAL;
PRAGMA busy_timeout = 5000;   -- wait instead of failing SQLITE_BUSY
PRAGMA wal_checkpoint(TRUNCATE);
