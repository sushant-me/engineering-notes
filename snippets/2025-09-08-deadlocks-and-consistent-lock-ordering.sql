# Deadlocks and consistent lock ordering (2025-09-08)

BEGIN;
SELECT id FROM accounts
 WHERE id IN (2, 5) ORDER BY id FOR UPDATE;

UPDATE accounts SET balance = balance - 10 WHERE id = 2;
UPDATE accounts SET balance = balance + 10 WHERE id = 5;
COMMIT;
