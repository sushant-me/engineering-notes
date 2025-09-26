**`completions` counts successful pod completions, `parallelism` caps how many run at once, and `backoffLimit` is the retry budget before the Job is marked `Failed`.**

```bash
kubectl get job batch-job -o jsonpath='completions={.spec.completions} parallelism={.spec.parallelism} backoffLimit={.spec.backoffLimit} succeeded={.status.succeeded} failed={.status.failed}{"\n"}'
kubectl get pods -l job-name=batch-job -o wide
kubectl get job batch-job -o jsonpath='{range .status.conditions[*]}{.type}={.status} reason={.reason}{"\n"}{end}'
```

While the Job runs, `succeeded` climbs towards `completions` and the number of non-terminated pods never exceeds `parallelism`; a finished Job reports no conditions at all, and a permanently failing one reports `Failed=True reason=BackoffLimitExceeded`.

A failure is `Failed=True reason=DeadlineExceeded` after fewer attempts than `backoffLimit` allows: `activeDeadlineSeconds` ran out first, and it caps wall-clock time independently of the retry budget.
