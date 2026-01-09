Redis is single-threaded for command execution, and persistence is a choice between RDB point-in-time snapshots, an append-only log, or both.

| Goal | Setting |
|---|---|
| Snapshot after 1000 key changes in 60s | `save 60 1000` (one line per rule; `save ""` disables RDB) |
| Append-only log | `appendonly yes` with `appendfsync everysec` (`always`/`no`) |
| Where files are written | `dir /var/lib/redis`, `dbfilename dump.rdb`, `appendfilename "appendonly.aof"` |
| Rewrite the log | `BGREWRITEAOF`, `auto-aof-rewrite-percentage 100` |
| Inspect at runtime | `redis-cli INFO persistence`, `redis-cli CONFIG GET dir`, `LASTSAVE` |
| Files on disk | `dump.rdb`; Redis 7 stores multi-part AOF under `appendonlydir/` |
| Back up | `redis-cli BGSAVE` (or `SAVE`, which blocks), then copy the RDB |
| Minimum hardening | `bind 127.0.0.1 -::1`, `protected-mode yes`, `requirepass`, `rename-command CONFIG ""` |

- `CONFIG SET dir` plus `dbfilename` followed by a write (`SET`, `SAVE`, `BGSAVE`) is an arbitrary-file-write primitive: with `dir /var/spool/cron` or an SSH `authorized_keys` path it becomes code execution as the Redis user, so disable `CONFIG`/`MODULE`, require a password and bind to loopback.
- `everysec` can lose up to one second of acknowledged writes after a crash while `always` fsyncs every write and costs throughput; back up the whole `appendonlydir/` directory, not one file, because Redis 7 keeps a manifest plus per-incarnation files.
