1. Assuming the constraint created an index: a foreign key adds a check that fires on the parent and creates nothing on the referencing column.
   Symptom: `DELETE FROM orders WHERE id=1` shows a sequential scan of `order_items` in `EXPLAIN`, and gets slower with every row inserted.
2. Indexing the column in the wrong position: an index on `(sku, order_id)` cannot serve the check, because the foreign key column is not the leading one.
   Symptom: an index that clearly exists in `pg_indexes` while the delete still scans.
3. Forgetting the amplification on bulk deletes: each parent row costs one index lookup per referencing row when indexed, and one full scan when not.
   Symptom: a cleanup job that runs for minutes on a few million rows and holds locks for the duration.
4. Dropping the index that was doing the work: `UNIQUE (order_id, sku)` indexes `order_id` first and serves the check, while `UNIQUE (sku, order_id)` does not.
   Symptom: a decommission that removes the only usable index, and parent deletes that slow down the following day.
