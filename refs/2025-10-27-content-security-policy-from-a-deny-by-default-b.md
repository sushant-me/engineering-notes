- W3C Content Security Policy Level 3 — `default-src` fallback, source lists, nonces, hashes, `strict-dynamic`, `report-to`.
  Settles the deny-by-default model and the rule that supplying a nonce or hash causes `'unsafe-inline'` to be ignored.
- W3C Content Security Policy Level 2 — `frame-ancestors`, `base-uri`, `form-action` and `report-uri`.
  Settles the directives that `default-src` does not cover, which is why they are the ones left out in practice.
- WHATWG HTML Standard — `<meta http-equiv="Content-Security-Policy">` delivery and the `nonce` content attribute.
  Settles which directives cannot be delivered in a meta element and how a nonce is hidden from attribute selectors.
- MDN Content-Security-Policy reference (Mozilla) — per-directive compatibility notes and observed browser behaviour.
  Settles the differences between what the specification permits and what browsers implement.
- web-platform-tests `content-security-policy/` suite — the conformance tests browsers are measured against.
  Settles the edge cases (empty source lists, invalid tokens, redirect handling) that decide whether a policy holds.
