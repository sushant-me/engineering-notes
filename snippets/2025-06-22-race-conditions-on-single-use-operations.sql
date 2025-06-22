# Race conditions on single-use operations (2025-06-22)

UPDATE coupons SET used_by = $1, used_at = now()
 WHERE code = $2 AND used_by IS NULL
RETURNING id;   -- zero rows returned => another request consumed it first
