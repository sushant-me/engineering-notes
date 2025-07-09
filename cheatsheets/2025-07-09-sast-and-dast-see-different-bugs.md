The two scanners answer different questions: static reads control and data flow in the source, dynamic exercises the deployed target with real requests.

| invocation | what it produces |
|---|---|
| `semgrep --config p/owasp-top-ten --sarif -o sast.sarif src/` | findings with `check_id` and line, uploadable to code scanning |
| `semgrep --config p/python --json f.py \| jq -r '.results[] \| "\(.check_id) \(.start.line)"'` | terse id-and-line list for diffing runs |
| `zap-baseline.py -t https://staging.example -J dast.json` | passive dynamic findings plus header and TLS observations |
| `zap-full-scan.py -t ... -r report.html` | active scan; only against a target you are allowed to attack |
| `zap-api-scan.py -t openapi.json -f openapi` | dynamic coverage over an API described by a spec |

Modifiers that matter: `--severity ERROR` and `--exclude-rule` on semgrep, `-a`/`-j` on ZAP for Ajax spiders. Neither proves reachability — a static hit can sit behind a feature flag and a dynamic hit can be the scanner's own payload reflected back — so confirm every finding by hand before writing it up.
Gotchas: a clean static run on tainted code usually means the ruleset does not model that framework call, not that the code is safe; and the baseline scan sends almost no payloads, so read the report as configuration coverage rather than vulnerability coverage.
