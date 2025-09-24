- Kubernetes documentation, "Specifying a Disruption Budget for your Application"
  Settles the voluntary versus involuntary disruption split and the use of minAvailable or maxUnavailable.

- Kubernetes API reference, policy/v1 PodDisruptionBudget
  Settles the field schema and the label selector that decides which pods the budget counts.

- Kubernetes documentation, "Safely Drain a Node"
  Settles how the Eviction API enforces a budget and therefore why a drain blocks instead of forcing a pod off.

- `man 1 kubectl-drain`
  Settles the flags that interact with a budget or bypass it, such as `--ignore-daemonsets` and `--disable-eviction`.

- Kubernetes documentation, "Pod Priority and Preemption"
  Settles that preemption and node failure are separate from a PDB, which constrains eviction requests only.
