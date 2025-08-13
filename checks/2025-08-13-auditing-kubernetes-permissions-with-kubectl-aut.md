**`kubectl auth can-i` is answered per resource, so a role that grants pods says nothing about `pods/exec`: run the checklist for the identity you care about instead of reading the Role YAML.**

```bash
for v in create pods get secrets create pods/exec create clusterrolebindings get nodes/proxy; do
  printf '%-28s %s\n' "$v" "$(kubectl auth can-i $v -n prod --as=system:serviceaccount:prod:builder 2>/dev/null || echo 'needs cluster access')"
done
kubectl auth can-i --list --as=system:serviceaccount:prod:builder -n prod 2>/dev/null | head -5 || \
  echo "no cluster: run this from a workstation whose kubeconfig can impersonate, the verb 'impersonate' is required"
```

On a cluster each line answers separately: `create pods/exec` is the one that turns a build service account into a shell in the namespace, and `get secrets` is the one that usually feeds it. `--list` expands the wildcards into the verbs and resources that actually matched, which is the fastest way to see that a role granting `*` on pods also granted exec.
Failure looks like `Error from server (Forbidden): users "..." cannot impersonate resource "..."` — your own identity lacks the `impersonate` verb, so the answer is about you, not the target. A `yes` on `create pods` next to a `no` on `create pods/exec` is the normal least-privilege result, not a contradiction.
