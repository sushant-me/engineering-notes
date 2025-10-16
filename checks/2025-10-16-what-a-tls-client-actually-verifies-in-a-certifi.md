**`openssl verify` validates the chain and the validity window but ignores the hostname unless you pass `-verify_hostname`; without it a certificate issued for another name still reports `OK`.**

```bash
d=$(mktemp -d) && cd "$d"
openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj /CN=TestCA -keyout ca.key -out ca.pem 2>/dev/null
openssl req -newkey rsa:2048 -nodes -subj /CN=good.example -keyout leaf.key -out leaf.csr 2>/dev/null
openssl x509 -req -in leaf.csr -CA ca.pem -CAkey ca.key -days 1 \
  -extfile <(printf 'subjectAltName=DNS:good.example') -out leaf.pem 2>/dev/null
openssl verify -CAfile ca.pem leaf.pem
openssl verify -CAfile ca.pem -verify_hostname wrong.example leaf.pem
```
Expected output: the first command prints `leaf.pem: OK` and exits 0 - the chain and the date range check out and the SAN is never consulted - while the second prints `error 62 at 0 depth lookup: hostname mismatch` and `error leaf.pem: verification failed`, exiting 2.

A failure looks like the second command also printing `OK`, which means the hostname check was dropped or the leaf carries no SAN at all. The same gap makes `openssl s_client`'s `Verify return code: 0 (ok)` useless as proof of a working TLS client, because it says nothing about the name the client asked for.
