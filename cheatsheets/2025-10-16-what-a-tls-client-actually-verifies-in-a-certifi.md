A TLS client verifies a chain to a trust anchor, the validity window, the extensions and the hostname - a valid signature somewhere in the message is not the check.

| check | what must hold |
|---|---|
| signature | each certificate's signature verifies with its issuer's public key |
| trust anchor | the chain terminates in the local store (`/etc/ssl/certs`, the OS, Java or Go store) |
| validity | `notBefore`/`notAfter` bracket the current time on every certificate in the chain |
| hostname | a `subjectAltName` entry matches; a CN alone is no longer accepted |
| `basicConstraints` | issuers carry `CA:TRUE`; a leaf asserting `CA:TRUE` is a defect |
| `keyUsage` | `keyCertSign` for issuers, `digitalSignature` for leaves |
| EKU | `serverAuth` for a server; a server-only certificate must not pass `clientAuth` |
| revocation | CRL or OCSP only where the client is configured for it; browsers commonly soft-fail |
| command | `openssl verify -CAfile ca.pem -verify_hostname example.com leaf.pem` |

Gotchas: `openssl s_client` prints `Verify return code: 0 (ok)` and still completes a handshake whose name check fails, so the code alone proves nothing about the hostname. A wildcard `*.example.com` matches `a.example.com` but never `example.com` itself.
