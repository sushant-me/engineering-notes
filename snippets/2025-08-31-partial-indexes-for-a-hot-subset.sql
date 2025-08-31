# Partial indexes for a hot subset (2025-08-31)

CREATE INDEX idx_orders_open_created
  ON orders (created_at DESC)
  WHERE status = 'open';

EXPLAIN SELECT id FROM orders
WHERE status = 'open' AND created_at > now() - interval '1 day';
