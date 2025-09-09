**In transaction pooling the server connection returns to the pool at COMMIT, so session-scoped state set by a client is not guaranteed to be present in that client's next transaction.**
```bash
python3 - <<'PY'
pool = [{"search_path": "public"}, {"search_path": "public"}]
def txn(setting=None):
    conn = pool.pop(0)
    if setting: conn["search_path"] = setting
    pool.append(conn); return conn["search_path"]   # returned to the pool at COMMIT
print("after SET search_path=app:", txn("app"), "| next txn sees:", txn())
PY
```

The first transaction sets `app` on the connection it borrowed, and the next transaction is served by the other pooled connection and reads `public` - the `SET` applied to a connection, not to a session.
Failure looks like code that issues `SET search_path` or `SET TIME ZONE` once at connect time and assumes it holds for later transactions; it works against a direct connection and silently misapplies through PgBouncer.
