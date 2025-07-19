Trusted fields are recorded by the journal writer itself, so they match the process that emitted an entry rather than the text of the message.

| invocation | what it selects |
|---|---|
| `journalctl _SYSTEMD_UNIT=sshd.service` | entries written by that unit, not every line mentioning `sshd` |
| `journalctl _PID=1234 -n 50 --no-pager` | the last 50 entries from one process id |
| `journalctl _UID=1000 --since today -o short-iso` | one user's entries, with the year in the timestamp |
| `journalctl -b -1 _COMM=sudo` | entries from the previous boot, matched on the process name |
| `journalctl -F _COMM` | the distinct values that exist for a field (`-N` lists every field name) |
| `journalctl -o json --output-fields=_PID,_COMM,_SYSTEMD_UNIT` | only the named fields, one JSON object per line |
| `journalctl --disk-usage` / `journalctl --verify` | how much is stored, and whether the files are intact |

Gotchas: `_PID` exists only on entries that came from userspace, so kernel messages have no `_PID` to filter on, and the journal holds nothing across a reboot unless `Storage=persistent` is set in `journald.conf`, which leaves `_BOOT_ID` with a single value to show.
`_AUDIT_LOGINUID` is deprecated in systemd 254 and later and is no longer filled in, so a filter on it returns nothing on a current host while working on an older one.
