**A PodDisruptionBudget gates voluntary eviction only, and `status.disruptionsAllowed` is the number that decides whether `kubectl drain` proceeds or waits.**

```bash
kubectl get pdb -A
kubectl get pdb api-pdb -o jsonpath='allowed={.status.disruptionsAllowed} healthy={.status.currentHealthy}/{.status.desiredHealthy}{"\n"}'
kubectl get pods -l app=api -o wide
```

`kubectl get pdb` prints the columns `MIN AVAILABLE  MAX UNAVAILABLE  ALLOWED DISRUPTIONS  AGE`, and a three-replica Deployment with `maxUnavailable: 1` reads `allowed=1 healthy=3/2`; the allowance is recomputed after every pod status change.

A failure is `disruptionsAllowed` stuck at `0`: `kubectl drain` retries forever with `Cannot evict pod as it would violate the pod's disruption budget`, which is the budget doing its job and not a broken node or a stuck drain.
