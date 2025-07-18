`wtmp` records successful logins and `btmp` records failed ones; both are binary arrays of utmp structs, so they are read with `last`, `lastb` and `utmpdump` rather than a text tool.

```bash
last -F -i -n 10                    # wtmp: full timestamps, no reverse DNS
lastb -F -i -n 10                   # btmp: failed logins
last -f /var/log/wtmp.1             # a rotated copy, selected by name
utmpdump /var/log/wtmp | tail -20   # raw records: type, pid, user, host, time
who -a; w                           # utmp: currently logged-in sessions only
```

- `-F` prints the full date with seconds and `-i` prints addresses instead of hostnames, which avoids DNS and works offline.
- `utmpdump` shows the record type, so `USER_PROCESS` is a live login and `DEAD_PROCESS` is a session whose process is gone, which is what a reboot leaves behind.
- Rotated copies keep their own names (`wtmp.1`, `btmp.1`), so a login older than the current file is still recoverable with `last -f`.
- `last` reads wtmp by default, while btmp is mode 0600 owned by root, which is why `lastb` returns nothing for an unprivileged user.

Gotcha: neither file is a text log, so ordinary log shipping ignores them, and a wtmp truncated to zero bytes is the classic sign that a record was removed rather than never written.
