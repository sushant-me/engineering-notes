# Planner statistics: what ANALYZE actually collects (2025-09-01)

ALTER TABLE orders ALTER COLUMN customer_id SET STATISTICS 1000;
ANALYZE orders;

SELECT attname, n_distinct, most_common_vals
FROM pg_stats
WHERE tablename = 'orders';
