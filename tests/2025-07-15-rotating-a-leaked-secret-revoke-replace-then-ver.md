Asserts that once the leaked key is removed from the verifier's key set, a token minted with it is rejected while one minted with its replacement is accepted.
```bash
python3 - <<'PY'
import hmac, hashlib
mint = lambda key: hmac.new(key, b"alice", hashlib.sha256).hexdigest()
old_token = mint(b"leaked-secret")
store = {b"replacement-secret"}                 # old value revoked, new value deployed
def accepted(token):
    return any(hmac.compare_digest(mint(k), token) for k in store)
assert accepted(mint(b"replacement-secret")) is True
assert accepted(old_token) is False, "old credential still verifies"
print("old credential rejected, replacement accepted")
PY
```

Needs python3 (standard library only); makes no network connection and writes nothing.
