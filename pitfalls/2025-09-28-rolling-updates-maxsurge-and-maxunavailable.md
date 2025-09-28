1. `maxUnavailable: 0` with nowhere to surge. The controller must create a pod above the desired count before it may terminate one.
   Symptom: `kubectl rollout status` hangs, the old pods keep serving, and the new pod stays `Pending` for lack of node capacity.
2. A readiness probe that never passes. A new pod is not counted as available until the probe succeeds, so the rollout never advances.
   Symptom: hours at the same revision with the new pod `Running` but `READY 0/1`.
3. `maxUnavailable` too high for the replica count. It is a count or a percentage, and a single-replica deployment goes fully down.
   Symptom: 5xx only during the deploy window, and only on services with one or two replicas.
4. Assuming old pods drain instantly. Endpoint removal races with in-flight requests, and a client-side connection pool outlives the readiness change.
   Symptom: a burst of `connection reset by peer` at the moment each old pod is deleted.
5. Pausing and forgetting. `kubectl rollout pause` stops progress and nothing resumes it automatically.
   Symptom: two ReplicaSets with non-zero desired counts days later, and a fleet serving two versions at once.
