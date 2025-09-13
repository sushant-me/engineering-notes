**Postgres indexes the parent side of a foreign key through its primary key and leaves the child side to you, so a child column with no leading-column index makes every parent delete read the whole child table.**

```sql
-- \d order_items shows the constraint but no index on order_id:
--   "order_items_order_id_fkey" FOREIGN KEY (order_id) REFERENCES orders(id)

SELECT c.conrelid::regclass AS child, a.attname
FROM pg_constraint c
CROSS JOIN LATERAL unnest(c.conkey) AS k(attnum)
JOIN pg_attribute a ON a.attrelid = c.conrelid AND a.attnum = k.attnum
WHERE c.contype = 'f'
  AND NOT EXISTS (SELECT 1 FROM pg_index i
                  WHERE i.indrelid = c.conrelid AND i.indkey[0] = k.attnum);
```

The query returns one row per unindexed foreign key, for example `order_items | order_id`; after `CREATE INDEX CONCURRENTLY idx_order_items_order_id ON order_items (order_id);` it returns zero rows. (`indkey` is 0-based, so `indkey[0]` is the index's leading column.)

A failure is a row still listed after the index was created: the index leads with a different column, and a composite index only serves the constraint check when the foreign key column comes first.
