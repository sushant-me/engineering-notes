Asserts that a directive omitted from a policy falls back to `default-src` and is therefore blocked by a deny-by-default baseline, and that `base-uri`, `form-action` and `frame-ancestors` are set explicitly with no `unsafe-inline`.

```python
python3 - <<'PY'
import re, sys
p = "default-src 'none'; script-src 'nonce-x' 'strict-dynamic'; base-uri 'none'; form-action 'self'; frame-ancestors 'none'"
d = {k: v.split() for k, v in re.findall(r"([a-z-]+)\s+([^;]+)", p)}
eff = d.get("img-src", d["default-src"])          # CSP fallback: unlisted -> default-src
bad = [m for m, c in [("img-src does not fall back to 'none'", eff != ["'none'"]), ("base-uri/form-action/frame-ancestors absent", not all(k in d for k in ("base-uri", "form-action", "frame-ancestors"))), ("unsafe-inline or unsafe-eval present", any(t in p for t in ("'unsafe-inline'", "'unsafe-eval'"))), ("script-src is not nonce-based", not any(t.startswith("'nonce-") for t in d["script-src"]))] if c]
print("FAIL:", bad) if bad else print("OK: deny-by-default baseline holds")
sys.exit(1 if bad else 0)
PY
```

Needs Python 3.7 or later with the standard library only; it parses a policy string and contacts no browser and no network.
