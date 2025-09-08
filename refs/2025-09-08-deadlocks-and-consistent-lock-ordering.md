**Where this is settled**

- **PostgreSQL documentation, "Explicit Locking"** (Chapter 13.3, Concurrency Control), §13.3.4 "Deadlocks".
  Settles automatic deadlock detection, that the aborted transaction is chosen unpredictably, and consistent lock ordering as the structural defence.

- **PostgreSQL documentation, Appendix A "PostgreSQL Error Codes"**.
  Settles SQLSTATE `40P01` `deadlock_detected` in class 40 "Transaction Rollback" - the code an application retries on and the value it should not swallow.

- **PostgreSQL documentation, the `SELECT` reference**, `FOR UPDATE` clause.
  Settles that the retrieved rows are locked and that the lock applies to the rows the statement returns, which is why the statement's ordering decides the lock order.

- **PostgreSQL documentation, `pg_locks` view** (with `pg_blocking_pids()`).
  Settles how to see which session holds which lock and which session is blocking which - the evidence that a deadlock was structural rather than a one-off.
