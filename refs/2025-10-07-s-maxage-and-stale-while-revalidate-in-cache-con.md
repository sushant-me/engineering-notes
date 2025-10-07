- RFC 9111, "HTTP Caching" — shared against private caches, freshness (`max-age`, `s-maxage`), `Vary`, `private`, `no-store`.
  Settles that `s-maxage` overrides `max-age` for shared caches only, and exactly what `private` does and does not forbid.
- RFC 5861, "HTTP Cache-Control Extensions for Stale Content" — `stale-while-revalidate` and `stale-if-error`.
  Settles the window semantics: a stale response may be served while a revalidation runs, not repeatedly without one.
- RFC 9110, "HTTP Semantics" — the `Cache-Control` header field definition and the directive registry.
  Settles the grammar a parser must accept, including comma-separated directives and quoted argument values.
- IANA "HTTP Cache-Control Directives" registry — the authoritative list of registered directives and their references.
  Settles whether a directive name is standard or a vendor extension before you rely on it at the edge.
- RFC 8246, "HTTP Immutable Responses" — the `immutable` directive.
  Settles when a client may skip revalidation altogether, which is a stronger promise than `stale-while-revalidate`.
