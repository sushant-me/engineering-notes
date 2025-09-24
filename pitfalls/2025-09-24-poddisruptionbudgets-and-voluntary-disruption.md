1. Expecting the budget to protect against crashes: it constrains evictions only, so a node failure or an OOM kill takes replicas down regardless.
   Symptom: a maintenance window that respected `maxUnavailable` still leaves the service short after an unrelated node dies.
2. A budget that permits no disruption: `minAvailable` equal to the replica count, or a selector matching the only running pod, makes every drain block.
   Symptom: `kubectl drain` reports that it cannot evict a pod without violating its disruption budget, and the budget shows `ALLOWED DISRUPTIONS 0`.
3. Label drift detaching the budget: the budget selects pods by label, so renaming the selector on the workload leaves it matching nothing.
   Symptom: `kubectl describe pdb` reports `ExpectedPods: 0` while the Deployment's pods are running, and drains stop being throttled.
4. A selector broad enough to span two workloads: one Deployment's pods then satisfy the floor for the other.
   Symptom: draining the node that hosts the saturated workload is allowed because replicas of an unrelated Deployment count towards the same budget.
