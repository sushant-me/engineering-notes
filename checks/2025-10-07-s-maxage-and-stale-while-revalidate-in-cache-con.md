**The header states the intent; `Age` and `X-Cache` show what the cache actually did with it.**

```bash
# two requests in a row: the second should carry Age > 0
curl -sI https://example.com/static/app.js | grep -iE 'cache-control|age|x-cache|vary'
sleep 5
curl -sI https://example.com/static/app.js | grep -iE 'cache-control|age|x-cache|vary'
```

Confirmed when the first response has no `Age` (it came from the origin) and the second has `Age` close to the seconds between the two calls.

Failure looks like `Age: 0` on every request, which means the edge is not storing the response at all — usually `private`, `no-store`, or a `Set-Cookie` on a response that never says `public`. A second failure mode is a response cached without `Vary: Accept-Encoding`, which then serves the wrong content encoding to the next client.
