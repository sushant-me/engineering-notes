# Reading EXPLAIN ANALYZE without guessing (2025-08-30)

BEGIN;
EXPLAIN (ANALYZE, BUFFERS)
UPDATE orders SET status = 'archived'
WHERE created_at < now() - interval '90 days';
ROLLBACK;
