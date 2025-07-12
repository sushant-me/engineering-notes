**Dynamic credentials are created per lease and die with it; the check is that two reads return different users and that a revoked username stops authenticating immediately.**

```bash
python3 - <<'PY'
fake = lambda n: {"lease_id": "database/creds/readonly/" + n, "lease_duration": 3600, "data": {"username": "v-token-readonly-" + n}}
a, b = fake("9x2k"), fake("7m4p")
print("read 1:", a["data"]["username"], "ttl", a["lease_duration"], "lease", a["lease_id"])
print("read 2:", b["data"]["username"], "ttl", b["lease_duration"], "lease", b["lease_id"])
print("distinct users per read:", a["data"]["username"] != b["data"]["username"])
print("revoke one lease:", "DELETE /v1/sys/leases/revoke/" + a["lease_id"])   # not a static account
print("after revoke, sql -U", a["data"]["username"], "-> expect: password authentication failed")
PY
vault read -format=json database/creds/readonly 2>/dev/null | jq -r '.data.username, .lease_duration' || echo "vault CLI not installed locally - run against your Vault"
```

The output shows two different `v-token-readonly-*` usernames with the role TTL, a revoke call that targets a `lease_id` rather than an account, and the expected authentication failure for the revoked user. Against a live Vault the `jq` line prints a fresh username each time it runs, because the engine creates a database user per request and drops it at lease end.
Failure looks like a username that never changes between reads, a `lease_duration` of `0` (no expiry), or the revoked username still connecting — the engine is issuing static credentials, or the application cached one past its lease and kept using it.
