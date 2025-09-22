**QoS class is derived by the API server from requests versus limits, the pod object reports the result, and the cgroup reports the consequence of the limits.**

```bash
kubectl get pod api-0 -o jsonpath='{.status.qosClass}{"\n"}'
kubectl get pod api-0 -o jsonpath='{range .spec.containers[*]}{.name} req={.resources.requests} lim={.resources.limits}{"\n"}{end}'
kubectl exec api-0 -- cat /sys/fs/cgroup/cpu.stat | grep -E 'nr_throttled|throttled_usec'
```

The first command prints `Burstable` when only memory carries a limit, `Guaranteed` only when every container sets CPU and memory requests equal to their limits, and `BestEffort` when no container sets either; `nr_throttled` counts periods in which the container hit its CPU ceiling.

A failure is a `Guaranteed` pod with `nr_throttled` climbing: the QoS class only decides eviction order, so hitting a CPU limit throttles the container regardless of how clean the class looks.
