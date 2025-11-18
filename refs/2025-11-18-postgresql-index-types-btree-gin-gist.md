- PostgreSQL documentation, "Index Types" (chapter 11, section 11.2)
  Settles which access method supports which operators: btree for equality and ordering, GIN for composite values, GiST for ranges and geometry.

- PostgreSQL documentation, "Using EXPLAIN" (chapter 14, section 14.1)
  Settles how to read a plan, and that EXPLAIN (ANALYZE, BUFFERS) is the ground truth for whether an index was used.

- PostgreSQL documentation, "GIN Indexes" (Internals)
  Settles the internal structure and the operator classes that make `@>`, `?` and `@@` indexable.

- PostgreSQL documentation, CREATE INDEX (SQL command reference)
  Settles the syntax for `USING gin|gist|btree`, operator classes and partial indexes.

- PostgreSQL documentation, "Statistics Used by the Planner" (chapter 14, section 14.2)
  Settles that selectivity estimates come from ANALYZE, so an unanalyzed table gets a plan no index can fix.
