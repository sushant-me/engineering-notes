# Covering indexes and index-only scans (2025-09-03)

CREATE INDEX idx_orders_cust_cover
  ON orders (customer_id, created_at DESC)
  INCLUDE (total);

EXPLAIN (ANALYZE, BUFFERS)
SELECT created_at, total FROM orders WHERE customer_id = 42;
