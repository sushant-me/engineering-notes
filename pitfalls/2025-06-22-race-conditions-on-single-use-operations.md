1. Check-then-act in application code. The handler reads the flag, decides the coupon is free and writes afterwards, so two requests that interleave both pass the read.
   Symptom: two rows for one code, or a record marked used by the second caller; sequential testing never shows it.
2. A read that looks like a lock but is not one. `SELECT ... FOR UPDATE` outside a transaction, or against a row that does not exist yet, holds nothing the other request waits on.
   Symptom: the limit holds in every manual test and fails on the first genuine pair of parallel requests.
3. Testing sequentially. A loop of HTTP requests is serialised by the client and by connection reuse, so the interleaving window is never entered.
   Symptom: "cannot reproduce" until a single-packet or multi-threaded test is used, after which it reproduces every time.
4. Idempotency key honoured only on retry. The key is recorded after the effect, so two parallel first attempts both execute and the retry path is never reached.
   Symptom: duplicate side effects even though the "same key twice" test passes cleanly.
5. Unique constraint added after the fact, with no backfill. The index stops the next race but existing rows already violate the invariant the application now assumes.
   Symptom: a migration fails on duplicate rows, or the business logic finds two active records where it expects one.
