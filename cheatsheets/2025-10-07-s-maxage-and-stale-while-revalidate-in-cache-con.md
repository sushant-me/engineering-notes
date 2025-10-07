Which freshness directive a given cache obeys, and which ones are only about who may store the response.

| directive | applies to | effect |
|---|---|---|
| `max-age=N` | any cache | fresh for N seconds |
| `s-maxage=N` | shared caches only | overrides `max-age` at the CDN or proxy |
| `stale-while-revalidate=N` | any cache | may serve stale for N s while refreshing |
| `stale-if-error=N` | any cache | may serve stale if the origin errors |
| `private` | shared caches | must not store (the browser still may) |
| `no-cache` | every cache | may store, must revalidate before reuse |
| `no-store` | every cache | must not write the response to storage |

```http
Cache-Control: public, max-age=60, s-maxage=600, stale-while-revalidate=30
Vary: Accept-Encoding
Age: 42
```

- `s-maxage` does not imply `public`. A shared cache still refuses a response marked `private` or carrying `Set-Cookie` unless `public` is present as well, and that is the usual reason an edge caches nothing.
- `Vary` is part of the cache key, not decoration: without `Vary: Accept-Encoding` the edge will hand a gzip body to a client that asked for identity.
- `Age` is the field that proves what happened — a response straight from the origin has no `Age` at all.
