A foreign key is enforced by triggers on both tables, and the child column is indexed only if you created that index.

```sql
-- every child column whose FK has no leading-column index
SELECT c.conrelid::regclass AS child, a.attname, c.conname
FROM pg_constraint c
CROSS JOIN LATERAL unnest(c.conkey) AS k(attnum)
JOIN pg_attribute a ON a.attrelid = c.conrelid AND a.attnum = k.attnum
WHERE c.contype = 'f'
  AND NOT EXISTS (SELECT 1 FROM pg_index i
                  WHERE i.indrelid = c.conrelid AND i.indkey[0] = k.attnum);

CREATE INDEX CONCURRENTLY idx_order_items_order_id ON order_items (order_id);
```

| action | statement |
|---|---|
| add the constraint without a long lock | `ALTER TABLE ... ADD CONSTRAINT ... NOT VALID;` then `ALTER TABLE ... VALIDATE CONSTRAINT ...;` |
| defer the check to commit | `... REFERENCES orders(id) DEFERRABLE INITIALLY DEFERRED` |
| read the constraint definition | `SELECT conname, conkey, confkey FROM pg_constraint WHERE conrelid = 'order_items'::regclass;` |

Gotchas: `ON DELETE CASCADE` does not remove the need for the index, it makes it more important, because the cascade path looks up child rows for every deleted parent row. `CREATE INDEX CONCURRENTLY` cannot run inside a transaction block, so it fails when issued through a migration tool that wraps each migration.
