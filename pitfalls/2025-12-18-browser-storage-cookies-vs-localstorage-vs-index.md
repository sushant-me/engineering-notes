1. Storing a session token in `localStorage`. It is sent by hand on every request and any XSS on the origin reads it, whereas `HttpOnly` keeps the cookie out of `document.cookie`; the symptom is a stolen session with no server-side trace of how the script got it.

2. Setting the cookie flags but not the scope. `HttpOnly; Secure; SameSite=Lax` on a cookie whose `Domain` is the registrable domain shares the session with every subdomain, so a compromised marketing host receives it.

3. Using `SameSite=None` without `Secure`. Browsers reject such a cookie outright, so the `Set-Cookie` appears to succeed while the session never persists and every request is a new session.

4. Setting the `__Host-` prefix with a `Domain`. The prefix requires `Secure`, `Path=/` and no `Domain` attribute, and a cookie that violates any of those is rejected even though the response carried the header.

5. Treating IndexedDB as private storage. It is per-origin, unencrypted at rest and readable by any script on the origin and by anyone holding the disk, so exported records outlive the token that fetched them.
