**`maxSurge` and `maxUnavailable` bound how far a rollout may deviate from the desired replica count, and the rollout only retires an old pod once a new one is Ready.**

```bash
kubectl get deploy api -o jsonpath='{.spec.strategy.rollingUpdate}{"\n"}'
kubectl get rs -l app=api -o custom-columns=NAME:.metadata.name,DESIRED:.spec.replicas,READY:.status.readyReplicas
kubectl rollout status deploy/api --timeout=60s
```

Both fields default to `25%`. With `maxSurge: 1, maxUnavailable: 0` the old ReplicaSet keeps its full desired count while the new one scales from zero, so the pod total is briefly `replicas + 1` and never drops below `replicas`.

A failure is `kubectl rollout status` returning `error: timed out waiting for the condition` while the old ReplicaSet still holds every replica: the new pods are Running but never Ready, so none is counted as available and no old pod may be retired.
