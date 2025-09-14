1. Wrapping the key in a function. `date_trunc('month', created_at) = '2025-09-01'` cannot be matched to partition bounds, so the plan touches every partition; the symptom is an `EXPLAIN` with one identical-cost scan per child.

2. Casting on the column instead of the literal. `created_at >= '2025-09-01'` prunes while `created_at::date >= '2025-09-01'` does not, which is why pruning appears to work for some queries on the same table and not others.

3. Reusing a generic plan. A prepared statement whose parameter value is unknown at plan time cannot be pruned, and the cached plan is then reused for every value; the symptom is a query that prunes in `EXPLAIN` but scans everything in the application.

4. Leaving a range uncovered. An insert whose key falls outside every partition fails with `no partition of relation ... found for row`; adding a default partition removes the error and silently accumulates the rows that pruning must then always include.

5. Omitting the partition key from a unique constraint. A unique constraint on a partitioned table must contain the partition key, so `UNIQUE(id)` alone is rejected and the working version has to be `UNIQUE(id, created_at)`, which no longer guarantees uniqueness of `id`.
