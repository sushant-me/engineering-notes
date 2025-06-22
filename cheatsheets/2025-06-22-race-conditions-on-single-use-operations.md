Race windows on one-shot operations, and the controls that close them instead of narrowing them.

| item | value |
|---|---|
| HTTP/2 tool | Burp Turbo Intruder `engine=Engine.HTTP2` + `queue` gate for the single-packet attack |
| one packet | append all requests to the same connection, then `engine.openGate(0)` |
| SQL atomicity | `UPDATE t SET used_by=$1 WHERE code=$2 AND used_by IS NULL RETURNING id` |
| rows returned | zero rows means the operation already happened; do not proceed |
| transaction | `BEGIN IMMEDIATE` takes the write lock at statement time, not at first write |
| unique constraint | `UNIQUE (user_id, coupon_id)` is the durable control; the app check is an optimisation |
| idempotency key | server stores `(key, request_hash, response)`; a repeat key returns the first response |
| same vs new key | same key twice tests idempotency, two keys in parallel tests the limit |

Gotchas: a `SELECT ... FOR UPDATE` inside a deferred transaction does not serialise anything in SQLite, and in Postgres it only locks rows that exist — a missing row lets both requests insert. And an idempotency key that is honoured on retry but not on the first parallel pair leaves the original race open.
