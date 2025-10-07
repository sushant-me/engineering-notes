1. **Setting `s-maxage` and expecting browsers to honour it.** It only overrides `max-age` for shared caches, so the browser keeps the `max-age` value or a heuristic default.
   Symptom: the CDN serves one freshness while browsers re-fetch or hold stale copies on a different schedule.
2. **Omitting `private` on an authenticated response that also sets `stale-while-revalidate`.** A shared cache is then allowed to store the response and serve the stale copy to a different user.
   Symptom: a cache hit shows one user another user's page, which is a data leak rather than a caching bug.
3. **Forgetting `Vary` on a header the origin actually varies on.** The cache key omits it, so responses for different values share one entry.
   Symptom: content negotiated for one `Accept-Encoding` or user is served to another.
4. **Treating `no-store` and `private` as interchangeable.** `no-store` forbids writing the response to storage anywhere, so the next read is always a miss.
   Symptom: every navigation fetches in full after a change that was only meant to keep the response out of the CDN.
5. **Letting a framework or CDN default override the origin header.** The effective `stale-while-revalidate` window ends up longer than the response asked for.
   Symptom: a fix is live on the origin but users keep seeing the old page until the edge window expires.
