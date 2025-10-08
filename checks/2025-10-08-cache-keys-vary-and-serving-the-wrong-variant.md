**A shared cache keys on method and URL by default, so a response that varies by request header must name that header in `Vary` or the first variant served is replayed to every later client.**
```bash
python3 - <<'PY'
def key(headers, vary):
    return (headers.get("Accept-Language", "") if "Accept-Language" in vary else "")
store = lambda vary: {key({"Accept-Language": l}, vary): l for l in ("en", "de")}
for vary in ("", "Accept-Language"):
    print(f"Vary: {vary!r:18} -> {sorted(store(vary).values())}")
PY
```

The no-`Vary` line prints one body (`['de']`) because both languages collapse onto the same key, so a single response is served to every client; naming `Accept-Language` prints both (`['de', 'en']`).
Failure looks like a cache key built from method and URL only: the first variant is fetched from the origin, every later client is served that copy, and the origin never sees the other requests.
