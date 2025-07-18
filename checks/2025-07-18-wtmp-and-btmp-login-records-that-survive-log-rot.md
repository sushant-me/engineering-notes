**`wtmp` and `btmp` are arrays of binary utmp structs, so a text reader shows fragments; the parsers print one record per field, and a rotated `wtmp.1` still parses.**

```bash
last -F -i -n 5; echo "---"; utmpdump /var/log/wtmp 2>/dev/null | tail -5
echo "--- raw vs parsed"; grep -c . /var/log/btmp 2>/dev/null || echo "btmp empty or unreadable"; lastb -F -n 5 2>/dev/null | head -3
```

`last -F -i` prints five login records with full timestamps and numeric source addresses, `utmpdump` prints the same records with the ut_type number and PID, and either parser on a rotated file (`last -F -f /var/log/wtmp.1`) still returns records because the format is self-describing per record.
Failure looks like `last: /var/log/wtmp: No such file or directory`, a `utmpdump` line of printable garbage with no field separation (the file is not a utmp array), or `lastb: cannot open /var/log/btmp: Permission denied` — btmp is mode `0660 root:utmp`, so reading it needs membership in `utmp` or root, and a non-empty output from `last` alone is not evidence that no failed logins were recorded.
