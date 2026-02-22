# Log redaction: filter at the source (2026-02-22)

REDACT = {"authorization", "cookie", "set-cookie", "password", "token",
          "secret", "api_key", "otp", "session"}

def scrub(obj, key=""):
    if key.lower() in REDACT:
        return "[REDACTED]"
    if isinstance(obj, dict):
        return {k: scrub(v, k) for k, v in obj.items()}
    if isinstance(obj, list):
        return [scrub(v, key) for v in obj]
    return obj
