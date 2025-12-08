**PKCE works because the token endpoint recomputes `BASE64URL(SHA256(code_verifier))` and refuses the exchange unless it equals the `code_challenge` sent at authorization time.**
```bash
python3 - <<'PY'
import hashlib, base64
verifier = "dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk"   # RFC 7636 Appendix B
challenge = base64.urlsafe_b64encode(hashlib.sha256(verifier.encode()).digest()).rstrip(b"=").decode()
expect = "E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM"
print("computed:", challenge)
print("match   :", challenge == expect)
PY
```

`match   : True` against the RFC 7636 Appendix B vector - the challenge is SHA-256 of the verifier, base64url encoded with padding stripped, and the raw verifier is only sent at the token exchange.
Failure looks like a challenge produced with standard base64 (`+`, `/`, trailing `=`) or the raw verifier reused as the challenge, which the server rejects with `invalid_grant`.
