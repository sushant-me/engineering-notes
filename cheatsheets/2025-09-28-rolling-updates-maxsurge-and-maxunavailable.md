`maxSurge` and `maxUnavailable` are the counts a rollout may hold above and below `spec.replicas` at any moment, and both default to 25%.

```yaml
strategy:
  type: RollingUpdate
  rollingUpdate:
    maxSurge: 1            # pods allowed above the desired count
    maxUnavailable: 0      # zero-downtime needs cluster room for the extra pod
```

```bash
kubectl rollout status deploy/api --timeout=120s
kubectl rollout pause deploy/api && kubectl rollout resume deploy/api
kubectl rollout undo deploy/api --to-revision=3
```

- A new pod counts as available only once its readiness probe passes, and `minReadySeconds` then holds it for a further period before it is counted.
- Both fields also accept a percentage, rounded down for `maxUnavailable` and up for `maxSurge`.

Gotcha: with `maxUnavailable: 0` and no spare capacity the rollout stalls at `Waiting for deployment "api" rollout to finish: 0 of 1 updated` until `progressDeadlineSeconds` expires and the condition becomes ProgressDeadlineExceeded, which is a stalled rollout rather than a failure.
