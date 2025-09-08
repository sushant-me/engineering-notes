1. Acquiring the same two rows in opposite orders. One transaction locking `id=2` then `id=5` while another takes `id=5` then `id=2` forms a cycle as soon as both are in flight. Symptom: the server logs `deadlock detected`, SQLSTATE `40P01`, and aborts one with `DETAIL: Process ... waits for ShareLock on transaction ...`.

2. Sorting without locking in the same statement. A later `UPDATE` chooses its own lock order, so an `ORDER BY` on an earlier `SELECT` buys nothing. Symptom: deadlocks that vanish during testing and return under load.

3. Mixing a bulk statement with row-at-a-time locking. `UPDATE ... WHERE id IN (1,2,3)` locks rows in an unspecified order and can cycle against a loop that locks ascending. Symptom: deadlocks that appear only while a batch job runs.

4. Holding a transaction open across application work. A transaction that waits on an HTTP call or user input keeps its locks for the whole request, widening a short race into a long one. Symptom: rows in `pg_locks` with `granted = false` and an `idle in transaction` backend in `pg_stat_activity`.

5. Retrying without jitter. Catching `40P01` and retrying immediately re-runs the same conflicting pair. Symptom: a burst of deadlock errors that clears only when the incoming load drops.
