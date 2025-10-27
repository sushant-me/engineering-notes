1. Trusting `default-src 'none'` to cover everything: it is a fallback for fetch directives only, and `base-uri`, `form-action` and `frame-ancestors` do not inherit it.
   Symptom: form submission and framing still work under a policy that reads as deny-all.
2. A host allowlist that includes an endpoint echoing content: `script-src https://cdn.example` permits anything that host serves, including a response built from a query parameter.
   Symptom: script execution through the allowlisted origin under a policy that looked strict.
3. Leaving `'unsafe-inline'` in one directive: it re-enables inline handlers and inline `<script>` for that directive, which is enough to defeat a nonce used elsewhere.
   Symptom: an injected `onerror=` still fires while the report shows the nonce policy as active.
4. Enforcing before reporting: a policy shipped straight to enforcement blocks a dependency nobody enumerated, and the only evidence is in the browser console.
   Symptom: a blank section of a page for users, no server-side error, and a violation report nobody is collecting yet.
