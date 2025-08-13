**Asserts that RBAC matches a subresource as its own resource: a rule granting `create` on `pods` does not authorise `pods/exec`, while a wildcard rule does.**

```python
import sys
def allows(rule, group, resource, verb):
    return ((verb in rule["verbs"] or "*" in rule["verbs"])
            and (group in rule["apiGroups"] or "*" in rule["apiGroups"])
            and (resource in rule["resources"] or "*" in rule["resources"]))
narrow = {"apiGroups": [""], "resources": ["pods"], "verbs": ["create"]}
wide = {"apiGroups": ["*"], "resources": ["*"], "verbs": ["*"]}
bad = allows(narrow, "", "pods/exec", "create") or not allows(wide, "", "pods/exec", "create")
print("FAIL: pods/exec is not matched as a distinct resource" if bad else
      "ok: wildcard grants pods/exec, a rule on pods does not")
sys.exit(1 if bad else 0)
```

Environment: python3 alone, no cluster; the same question against a live cluster is `kubectl auth can-i create pods/exec --as=system:serviceaccount:prod:builder -n prod`, which needs the `impersonate` verb on your own identity.
