# PostgreSQL index types: btree, GIN, GiST (2025-11-18)

CREATE INDEX idx_events_tags ON events USING gin (tags);
CREATE INDEX idx_events_created ON events (created_at DESC);

EXPLAIN (ANALYZE, BUFFERS)
SELECT id FROM events
WHERE tags @> ARRAY['prod'] AND created_at > now() - interval '1 day';
