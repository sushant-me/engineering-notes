A PodDisruptionBudget limits voluntary disruption (drains, upgrades, deschedulers) and never an involuntary crash, eviction by the kubelet, or node loss.

| field | effect |
|---|---|
| `maxUnavailable: 1` | at most one selected pod may be unavailable at a time |
| `minAvailable: 2` | the same floor for a 3-replica workload, expressed as a count |
| `selector.matchLabels` | pods that do not match are outside the budget entirely |
| `status.disruptionsAllowed` | how many evictions the API will accept right now |
| `status.currentHealthy` / `desiredHealthy` | the inputs the allowance is computed from |
| `unhealthyPodEvictionPolicy` | `IfHealthyBudget` (default) or `AlwaysAllow`, for pods already unhealthy |
| `kubectl drain --disable-eviction` | issues plain deletes, so the budget API is never consulted |
| `kubectl get pdb -A` | finds budgets reporting zero allowed disruptions |

Gotchas: a PDB selects by label, so changing the workload's labels silently detaches it and later drains stop accounting for those pods with no error. Deleting the PDB is what unblocks a drain that cannot make progress; `--disable-eviction` also unblocks it, but by discarding the guarantee you configured.
