**Where this is settled**

- **Kubernetes documentation, "Using RBAC Authorization"**.
  Settles Role and ClusterRole rules, the `*` wildcard, `resourceNames`, subresources such as `pods/exec`, and how aggregated ClusterRoles combine.

- **Kubernetes documentation, "Authorization Overview"**.
  Settles that every request is authorised by the API server's authorizer chain, and that `kubectl auth can-i` asks that chain rather than reading a policy file.

- **kubectl reference, `kubectl auth can-i`**.
  Settles `--list`, `--as`, `--as-group`, `-n`/`--namespace`, `--subresource`, and the exit status a scripted audit depends on.

- **Kubernetes API reference, `SelfSubjectAccessReview`** (authorization.k8s.io/v1).
  Settles that the answer reflects the live RBAC, webhook, Node or ABAC authorizers, and therefore what an impersonated service account token could actually do.
