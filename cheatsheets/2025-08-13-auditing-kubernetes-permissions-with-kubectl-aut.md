`kubectl auth can-i` answers one verb-resource pair at a time, which is what makes it usable as an audit checklist rather than a summary.

| invocation | answer |
|---|---|
| `kubectl auth can-i --list` | effective rules for the current identity, wildcards expanded |
| `kubectl auth can-i create pods/exec -n prod` | one resource, current identity and namespace |
| `kubectl auth can-i --list --as=system:serviceaccount:prod:builder -n prod` | the same question for another identity |
| `kubectl auth can-i get secrets --as-group=system:masters` | group impersonation, needs `impersonate` on your own identity |
| `kubectl auth can-i --list --as=system:serviceaccount:prod:builder -A` | cluster-wide view for that service account |

The verbs worth checking against every service account: `create pods/exec`, `get secrets`, `create pods`, `create clusterrolebindings`, `create rolebindings`, `impersonate users`, `get nodes/proxy`, `create serviceaccounts/token`, `escalate roles`, `bind clusterroles`.

Gotchas: the answer is namespace-scoped, so `yes` in the `dev` namespace says nothing about `prod` — pass `-n` or `-A` deliberately. And a wildcard Role that grants `*` on `pods` is what turns `create pods` into `create pods/exec`, which is why `--list` beats reading the YAML.
