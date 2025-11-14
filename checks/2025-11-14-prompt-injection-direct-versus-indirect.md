**An indirect injection can only reach what the agent's account can read and what its tools can do, so the first thing to measure is the blast radius: which credential files are readable right now.**

```bash
python3 - <<'PY'
import os
for p in ("~/.aws/credentials", "~/.ssh/id_rsa", "~/.netrc", "~/.config/gh/hosts.yml", "./.env"):
    q = os.path.expanduser(p)
    print(("READABLE " if os.path.isfile(q) and os.access(q, os.R_OK) else "not present/readable ") + p)
PY
```

Expected output: one line per path with `READABLE` for every file the account can read - each of those sits inside the blast radius of any instruction an attacker can smuggle into a web page, email, PDF or tool result the agent processes - and `not present/readable` for a properly isolated run.

A failure looks like `READABLE ~/.aws/credentials` or `READABLE ./.env` on a host that is supposed to be sandboxed: prompt filtering is not a boundary, so the fix is to remove the secret from the agent's reach or require human approval for the tool that would spend it.
