1. Setting a CPU limit and expecting no throttling. A CPU limit is a CFS quota, so the container is throttled at the boundary even while the node has idle cores. Symptom: `container_cpu_cfs_throttled_seconds_total` climbing and p99 latency rising with node CPU under half.

2. Setting requests far below real usage. The scheduler packs nodes on requests, not limits, so several pods each exceeding their request oversubscribe the node. Symptom: pods evicted or OOM-killed together, on a node whose limit sums exceed its capacity.

3. Leaving memory limits unset. A container with no memory limit can consume the node and trigger a node-level OOM that kills unrelated pods. Symptom: `OOMKilled` on a neighbour rather than on the leaking workload.

4. Expecting `Guaranteed` without meeting its definition. QoS is derived: requests must equal limits for both CPU and memory on every container in the pod. Symptom: `kubectl get pod -o jsonpath='{.status.qosClass}'` reporting `Burstable` on a deployment believed to be Guaranteed.

5. Forgetting that init containers count. A pod's effective request is the maximum of its init containers and the sum of its app containers. Symptom: a pod Pending with `Insufficient cpu` although its application containers are small.
