# Range partitioning and partition pruning (2025-09-14)

CREATE TABLE events (id bigint, created_at timestamptz NOT NULL)
  PARTITION BY RANGE (created_at);

CREATE TABLE events_2025_09 PARTITION OF events
  FOR VALUES FROM ('2025-09-01') TO ('2025-10-01');

EXPLAIN SELECT count(*) FROM events
WHERE created_at >= '2025-09-01' AND created_at < '2025-09-08';
