**Key-based redaction is not enough: a recursive filter blanks `Authorization` and `password`, and the same secret in a URL query string survives untouched in the output.**

```bash
python3 - <<'PY'
REDACT = {"authorization", "cookie", "password", "token", "secret", "api_key", "otp", "session"}
def scrub(o, k=""):
    if k.lower() in REDACT: return "[REDACTED]"
    if isinstance(o, dict): return {kk: scrub(vv, kk) for kk, vv in o.items()}
    if isinstance(o, list): return [scrub(v, k) for v in o]
    return o
print(scrub({"headers": {"Authorization": "Bearer eyJhbGciOi..."}, "url": "/callback?token=eyJhbGciOi...", "body": {"password": "hunter2"}}))
PY
```

Expected output: `{'headers': {'Authorization': '[REDACTED]'}, 'url': '/callback?token=eyJhbGciOi...', 'body': {'password': '[REDACTED]'}}` - two of the three secrets are scrubbed and the one embedded in a string is not, which is why the filter also has to run over parsed URL parameters and message fields.

A failure looks like `token=eyJhbGciOi...` reaching a log file or a span attribute: the value never appeared as a key of its own, so test the redactor against a corpus of real requests (headers, URLs, exception text) instead of the field names you remembered.
