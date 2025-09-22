A request is what the scheduler reserves and what CPU shares derive from; a limit is the cgroup ceiling, and the QoS class is computed from the combination rather than set as a field.

| field | effect |
|---|---|
| `requests.cpu` | scheduler reservation; sets the cgroup CPU weight used under contention |
| `requests.memory` | scheduler reservation; also used for eviction ranking |
| `limits.cpu` | CFS quota in `cpu.max`; exceeding it throttles, because CPU is compressible |
| `limits.memory` | cgroup `memory.max`; exceeding it OOM-kills the container, because memory is not compressible |
| no CPU limit | Burstable: the container may burst into whatever the node has idle |
| `Guaranteed` | every container sets requests equal to limits for both CPU and memory; evicted last |
| `Burstable` | at least one request or limit set, but not all equal |
| `BestEffort` | no requests and no limits on any container; evicted first |
| eviction rank | pods over their requests are evicted before those at or below them |

Gotchas: `requests.cpu: 1` is not a cap, so without `limits.cpu` a Burstable pod can consume a whole idle node. Setting a CPU limit far above the request trades latency for throttling, because the CFS quota is enforced per 100 ms period - a burst longer than the period is throttled even when the node has spare capacity.
