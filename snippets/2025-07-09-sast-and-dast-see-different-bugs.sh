# SAST and DAST see different bugs (2025-07-09)

semgrep --config p/owasp-top-ten --sarif -o sast.sarif src/
docker run --rm -t ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py -t https://staging.example -J dast.json
