1. **Putting the database on a network filesystem.** WAL needs working shared memory (`-shm`) and `mmap`, which NFS and SMB do not provide reliably.
   Symptom: `SQLITE_IOERR`, "database is locked", or corruption under concurrent access that never reproduces on local disk.
2. **Expecting WAL to allow concurrent writers.** Readers stopped blocking the writer; writers still serialise against each other.
   Symptom: `SQLITE_BUSY` on the second write transaction unless `busy_timeout` is set, which makes it wait instead of failing.
3. **Leaving a read transaction open.** A reader holds one consistent snapshot, so no checkpoint can advance past it.
   Symptom: the `-wal` file grows to a multiple of the database size and never shrinks back.
4. **Copying only the `.db` file while a WAL exists.** Recent commits may live in the WAL rather than the main database.
   Symptom: the restored copy is missing the most recent transactions, and the original still has them.
5. **Reading `synchronous=NORMAL` as free durability.** With WAL it does not fsync on every commit, so an OS crash or power loss can lose recent transactions, although a process crash cannot.
   Symptom: rows committed seconds before an outage are gone after the machine reboots.
