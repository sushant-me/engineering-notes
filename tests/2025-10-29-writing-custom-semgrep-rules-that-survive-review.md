Asserts that a rule passes `semgrep --test` against a positive and a negative fixture, which is the check that stops a new rule from flooding a build.
```bash
d=$(mktemp -d /tmp/sg.XXXX); cd "$d"
printf 'rules:\n  - id: python-subprocess-shell-true\n    languages: [python]\n    severity: ERROR\n' > rule.yaml
printf '    message: pass a list of arguments instead of shell=True\n    patterns:\n' >> rule.yaml
printf '      - pattern: subprocess.$F(..., shell=True, ...)\n' >> rule.yaml
printf '      - pattern-not: subprocess.$F("...", shell=True, ...)\n' >> rule.yaml
printf 'import subprocess\n' > rule.py
printf '# ruleid: python-subprocess-shell-true\nsubprocess.run(cmd, shell=True)\n' >> rule.py
printf '# ok: python-subprocess-shell-true\nsubprocess.run("ls", shell=True)\n' >> rule.py
semgrep --test --config rule.yaml rule.py
```

Needs `semgrep` on PATH (`python3 -m pip install semgrep`); the fixture annotations sit on their own line above the code, and it writes only under /tmp.
