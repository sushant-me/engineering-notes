Start from `default-src 'none'` and opt into each directive you need, so a directive you forget fails closed instead of open.

| Directive | What it governs |
|---|---|
| `default-src 'none'` | fallback for every `*-src` directive you did not set |
| `script-src 'nonce-<random>' 'strict-dynamic'` | script execution; a fresh per-response nonce, and `strict-dynamic` lets a trusted script load its own dependencies |
| `style-src 'self'` | stylesheets, including inline `<style>` unless a nonce or hash is present |
| `img-src 'self' data:` | images; `data:` is needed for inlined icons |
| `connect-src 'self'` | `fetch`, XHR, WebSocket and `EventSource` targets |
| `base-uri 'none'` | `<base href>` injection that would re-point relative URLs |
| `form-action 'self'` | where forms may submit, independent of `default-src` |
| `frame-ancestors 'none'` | who may embed this page; supersedes `X-Frame-Options` |
| `report-uri` / `report-to` | where violation reports go; ship `Content-Security-Policy-Report-Only` first to collect them |

- Host allowlists are the weak form: a JSONP endpoint or an open redirect on an allowlisted CDN serves attacker script. A per-response nonce with `'strict-dynamic'` is the strong form - and adding `'strict-dynamic'` makes host entries and `'unsafe-inline'` in the same directive ignored.
- `default-src` does not cover `frame-ancestors`, `base-uri`, `form-action` or `sandbox`, so omitting them is silently permissive; set each one explicitly rather than trusting the fallback.
