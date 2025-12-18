Cookies are sent automatically with every matching request; `localStorage` and `IndexedDB` are per-origin and never sent, so anything stored there is reachable by any script running on the origin.

| store | sent with requests | lifetime | readable by JS |
|---|---|---|---|
| cookie | yes, per `Domain`/`Path`/`SameSite` | `Max-Age`, `Expires` or session | no, if `HttpOnly` |
| `localStorage` | no | until cleared | yes, synchronously |
| `sessionStorage` | no | tab lifetime | yes, synchronously |
| `IndexedDB` | no | until cleared | yes, asynchronous API |
| Cache Storage | no | until cleared or evicted | yes, via the service worker |

```http
Set-Cookie: session=...; HttpOnly; Secure; SameSite=Lax; Path=/; Max-Age=3600
Set-Cookie: __Host-session=...; HttpOnly; Secure; SameSite=Strict; Path=/
```

Gotchas: a `__Host-` prefixed cookie must be `Secure`, must have `Path=/`, and must not set `Domain`, or the browser rejects it; and `localStorage` is synchronous per origin, so a large write blocks the main thread.
