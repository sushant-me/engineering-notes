Order of operations for a credential that has already leaked: revoke, replace, verify, then remove the cause.

| step | command or check |
|---|---|
| revoke first | provider revoke endpoint, `vault lease revoke`, or `gitlab-rails runner` token revoke — before any history rewrite |
| confirm revocation | `curl -s -o /dev/null -w '%{http_code}\n' -H "Authorization: Bearer $OLD" https://api.example/v1/me` → expect `401` |
| mint replacement | `openssl rand -base64 48` or `python3 -c "import secrets;print(secrets.token_urlsafe(48))"` |
| verify new value | same call with the new token → `200`, from two different hosts |
| find the blast radius | provider audit log filtered to the credential id, over the last rotation period |
| enforce the pattern | pre-commit: `gitleaks git --pre-commit --staged`; CI: `trufflehog git file://. --only-verified` as a blocking job |
| remove from history | `git filter-repo --path secret.env --invert-paths` (pip install git-filter-repo) — only after revocation, and coordinate the force-push |

Gotchas: deleting the file, force-pushing or taking the repository private does not un-leak the value, and the blob stays reachable in `git cat-file` until an explicit filter plus garbage collection runs. Rotating a secret that appears in logs or backups requires the same treatment: the copy in the log is as live as the one in the repo.
