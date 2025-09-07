# Composite index column order is not arbitrary (2025-09-07)

CREATE INDEX idx_events_type_created
  ON events (type, created_at DESC);

SELECT id FROM events
WHERE type = 'click'
  AND created_at >= now() - interval '1 hour'
ORDER BY created_at DESC
LIMIT 100;
