A file capability grants named privileges instead of all of root's, and the set that actually applies is the process's effective set.

| set | field in `/proc/<pid>/status` | meaning |
|---|---|---|
| permitted | `CapPrm` | capabilities the process may raise |
| inheritable | `CapInh` | preserved across `execve` for file-capability binaries |
| effective | `CapEff` | currently in force |
| bounding | `CapBnd` | ceiling; a dropped capability can never be regained |
| ambient | `CapAmb` | retained across `execve` for non-privileged binaries |

```bash
getcap -r / 2>/dev/null
capsh --decode=$(awk '/CapEff/{print $2}' /proc/self/status)
setcap cap_net_bind_service,cap_net_raw+ep ./server
getfattr -m - -d ./server     # the capability lives in security.capability
```

Gotcha: `getcap` reads the `security.capability` extended attribute, so a plain `cp` or a `zip` round trip drops the capability with no error; and the effective set is cleared on `execve` unless the file grants it, so `CapPrm` alone does not survive.
