**A span crosses a process boundary in the W3C `traceparent` header, whose four fields are fixed width: version, 32-hex trace id, 16-hex parent span id and flags.**

```bash
python3 - <<'PY'
import re
tp = "00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-01"
m = re.fullmatch(r"([0-9a-f]{2})-([0-9a-f]{32})-([0-9a-f]{16})-([0-9a-f]{2})", tp)
print("parsed", m.group(2), m.group(3), "sampled" if int(m.group(4), 16) & 1 else "not sampled")
PY
```

The output that confirms it: `parsed 4bf92f3577b34da6a3ce929d0e0e4736 00f067aa0ba902b7 sampled` shows trace id, span id and the sampled bit occupying the widths a receiving service expects.

What failure looks like: `AttributeError: 'NoneType' object has no attribute 'group'` from `fullmatch`, which is what an upper-case hex id, a 16-character trace id, or a B3-style `X-B3-TraceId` header produces; the trace looks complete locally and fragments only at the service boundary.
