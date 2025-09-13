Where this is settled:

- PostgreSQL documentation, "Constraints" (5.5.5, Foreign Keys) — states that a foreign key adds an enforcement check and that the referencing columns need their own index if deletes and key updates on the parent are to avoid a sequential scan of the child.
- PostgreSQL documentation, "CREATE INDEX" — settles the index syntax, and that an index is a separate object from the constraint it exists to serve.
- PostgreSQL documentation, "System Catalogs" (`pg_constraint`, `pg_index`) — settles that a foreign key appears in `pg_constraint` and contributes no row to `pg_index`, which is why any detection query has to join the two.
- ISO/IEC 9075-2 (SQL), the referential constraint definition — settles that the standard requires the referenced key to be unique and the constraint to be enforced, and says nothing about indexing the referencing column, which is an implementation decision.
- PostgreSQL documentation, "ALTER TABLE" — settles `ADD CONSTRAINT ... NOT VALID` followed by `VALIDATE CONSTRAINT`, the way the constraint and its index are added to a live table without a long lock.
