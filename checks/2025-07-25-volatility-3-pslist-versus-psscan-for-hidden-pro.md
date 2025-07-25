**pslist follows the kernel's ActiveProcessLinks list; psscan carves _EPROCESS pool blocks instead, so the two disagree exactly on processes that were unlinked from the list.**

```bash
vol -f /tmp/memory.raw windows.pslist | awk '{print $1}' | grep -E '^[0-9]+$' | sort -u > /tmp/ps.txt
vol -f /tmp/memory.raw windows.psscan | awk '{print $1}' | grep -E '^[0-9]+$' | sort -u > /tmp/scan.txt
comm -13 /tmp/ps.txt /tmp/scan.txt    # PIDs carved from pool but absent from the list
```

The output that confirms it: a non-empty list of PIDs that exist in pool memory yet not in the linked list is the hiding pattern a rootkit produces by unlinking an _EPROCESS entry.

What failure looks like: treating every extra PID as proof of hiding, when pool reused by exited processes yields the same diff; confirm each candidate against windows.pstree, windows.cmdline and windows.netscan before calling it hidden.
