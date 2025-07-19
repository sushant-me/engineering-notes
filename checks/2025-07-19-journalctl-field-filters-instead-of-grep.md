**A field filter matches the writer's own metadata, while a text search matches the same string in any message body, so the two counts diverge and only the field filter is attributable.**

```bash
f=$(journalctl --no-pager -n 500 -o json 2>/dev/null | jq -r 'select(._COMM) | ._COMM' | sort -u | head -1)
echo "field-matched count for _COMM=$f:"; journalctl --no-pager -n 500 _COMM="$f" 2>/dev/null | wc -l
echo "text-matched count for '$f':";       journalctl --no-pager -n 500 2>/dev/null | grep -c -- "$f"
journalctl --no-pager -n 3 -o json 2>/dev/null | jq -r 'select(._COMM) | "\(._PID) \(._COMM) \(._SYSTEMD_UNIT) \(._BOOT_ID[0:8])"'
```

The two counts differ: the field filter returns only the lines that process emitted, the grep count also includes unrelated units that merely mention the name in their message text. The JSON lines confirm the fields exist on each record — `_PID`, `_COMM`, `_SYSTEMD_UNIT` and a `_BOOT_ID` you can group by to separate the current boot from earlier ones.
Failure looks like the field filter returning zero on a host where the journal is volatile and only holds the current boot, or `_COMM` missing from the JSON entirely, which means the records came from a source that does not set the trusted fields.
