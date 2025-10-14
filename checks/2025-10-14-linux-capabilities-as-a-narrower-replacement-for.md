**Capabilities are process state, not a binary property — list what a file can grant and what a running process actually holds.**

```bash
# file capabilities on installed binaries
getcap -r / 2>/dev/null | head

# the running process's sets, as hex bitmasks
grep -E 'Cap(Inh|Prm|Eff|Bnd)' /proc/$$/status

# decode the effective mask into names
capsh --decode=$(awk '/CapEff/{print $2}' /proc/$$/status)
```

Confirmed when the binary carries only the intended capability (`cap_net_raw+ep`) and the decoded `CapEff` for a service is a short list with an empty `CapBnd` beyond it.

Failure looks like `cap_sys_admin` or `cap_setuid` in the permitted set, which is most of root in practice, or a `CapBnd` that still contains capabilities the service will never use — the bounding set is the upper limit for anything it can ever acquire, including through `execve`.
