A Job needs `completions` successful pods, runs at most `parallelism` of them at once, and stops after `backoffLimit` failures or `activeDeadlineSeconds`, whichever comes first.

```yaml
spec:
  completions: 10              # successful pods required
  parallelism: 3               # concurrent pods, default 1
  backoffLimit: 4              # pod-level failures before Failed
  activeDeadlineSeconds: 3600  # wall clock, independent of retries
  completionMode: Indexed      # each pod gets JOB_COMPLETION_INDEX
  template:
    spec:
      restartPolicy: OnFailure # restart in place; Never creates a new pod
```

```bash
kubectl get job backup -o jsonpath='{.status.succeeded}/{.spec.completions}{"\n"}'
kubectl get pods -l job-name=backup --field-selector status.phase=Failed
```

Gotcha: with `restartPolicy: OnFailure` a crash-looping container is restarted inside the same pod, and those container restarts are not each counted against `backoffLimit`, so a Job can look healthy while its pod's restart count climbs. `activeDeadlineSeconds` then fails the Job on wall-clock time regardless of how many retries remain.
