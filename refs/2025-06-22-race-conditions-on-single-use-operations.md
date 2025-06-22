Where this is settled:

- PostgreSQL documentation, "Transaction Isolation" (13.2.1, Read Committed) — settles that two concurrent transactions both see the pre-update row version, so a read-then-write check in application code cannot exclude the second request.
- PostgreSQL documentation, "INSERT" (`ON CONFLICT`) and "UPDATE" — settle the atomic conditional write: `UPDATE ... WHERE used_by IS NULL RETURNING id` re-evaluates the predicate against the latest row version and returns zero rows to the loser.
- RFC 9113, "HTTP/2" — settles that many streams share one connection and may be delivered concurrently, which is why the race is reachable from a single client with no parallelism tooling.
- PostgreSQL documentation, "Advisory Locks" (13.3.5) — settles cross-session mutual exclusion keyed by an application identifier, for operations that have no row to update.
- MITRE CWE-362, "Concurrent Execution using Shared Resource with Improper Synchronization ('Race Condition')" — the canonical entry for the class and its relationship to time-of-check/time-of-use.
