# OAuth PKCE in two minutes (2025-12-08)

import hashlib, base64, secrets

verifier = base64.urlsafe_b64encode(secrets.token_bytes(32)).rstrip(b"=")
challenge = base64.urlsafe_b64encode(
    hashlib.sha256(verifier).digest()).rstrip(b"=")
# GET /authorize?...&code_challenge=...&code_challenge_method=S256
