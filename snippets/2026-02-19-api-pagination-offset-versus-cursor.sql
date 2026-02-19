# API pagination: offset versus cursor (2026-02-19)

-- stable keyset pagination
SELECT id, created_at, title
FROM posts
WHERE (created_at, id) < (:last_created_at, :last_id)
ORDER BY created_at DESC, id DESC
LIMIT :limit;          -- limit clamped to <= 100 server side
