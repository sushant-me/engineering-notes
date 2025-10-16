# What a TLS client actually verifies in a certificate chain (2025-10-16)

openssl s_client -connect example.com:443 -servername example.com </dev/null 2>/dev/null \
  | openssl x509 -noout -subject -issuer -ext subjectAltName

openssl verify -CAfile ca.pem -verify_hostname example.com leaf.pem
