Redact at the source: choose the fields that may be logged, and drop or mask everything else before the record is serialised.

| Task | Approach |
|---|---|
| Mask by key | `if key.lower() in REDACT: return "[REDACTED]"`, recursing through dicts and lists |
| Header names to always mask | `authorization`, `cookie`, `set-cookie`, `proxy-authorization`, `x-api-key` |
| Body fields to always mask | `password`, `token`, `otp`, `secret`, `client_secret`, `refresh_token` |
| Query strings | parse and mask by parameter name; a raw URL is not a field |
| Structured logging | `logger.info("login", extra={"user": u, "token": "[REDACTED]"})` |
| Framework hook | a `logging.Filter` subclass, or a `structlog` processor |
| Known-bad corpus | keep real samples and assert the scrubbed output contains none of the secrets |
| Payload-level leaks | exception text, `repr(request.headers)`, span attributes and traces |

- Key-based redaction misses values embedded in strings: `?access_token=...` in a URL, `Bearer ...` inside a message field, or a stack trace containing locals; test the redactor against a corpus rather than the field names you remembered.
- Never log the whole request or response object and rely on a downstream filter: once a secret is in a log file, in a SIEM, or in a backup, the only fix is revocation and rotation, because you no longer control the copies.
