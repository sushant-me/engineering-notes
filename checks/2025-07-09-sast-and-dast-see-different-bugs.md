**A static scan reads the data flow in the source and reports sinks it can trace; a dynamic scan exercises the deployed target and reports response behaviour, so their finding sets barely overlap.**

```bash
mkdir -p /tmp/sast-demo && cd /tmp/sast-demo && cat > v.py <<'EOF'
import subprocess
from flask import Flask, request
app = Flask(__name__)
@app.route("/p")
def p():
    return subprocess.check_output(request.args["c"], shell=True)
EOF
semgrep --config p/python --json v.py | jq -r '.results[] | "\(.check_id) \(.start.line)"'
```

The static run prints `python.lang.security.audit.subprocess-shell-true.subprocess-shell-true 6` (with `subprocess-injection` and `dangerous-subprocess-use` alongside it) pointing at the `subprocess.check_output(...)` line, with no HTTP request needed. A dynamic scan against the same app can only report this path if you send `?c=` yourself; it will instead surface things the file never shows, such as a missing `Content-Security-Policy` header or a verbose error page.
Failure looks like a clean static run on a file you know is tainted, which usually means the ruleset does not cover the framework call, or a dynamic report with no evidence line for the request that triggered it.
