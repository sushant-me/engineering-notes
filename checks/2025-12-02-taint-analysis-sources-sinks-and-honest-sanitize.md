**Taint mode follows data from a source to a sink and stops at a sanitizer - but only at the sanitizer that matches the sink: `shlex.quote` cuts the flow into `os.system` for the safe function while the raw call is still reported.**

```bash
d=$(mktemp -d)
printf 'import os, shlex\nos.system("echo " + input())\nos.system("echo " + shlex.quote(input()))\n' > "$d/app.py"
cat > "$d/rule.yaml" <<'YML'
rules:
  - {id: shell-injection, languages: [python], mode: taint, severity: ERROR, message: "untrusted input reaches os.system",
     pattern-sources: [{pattern: input()}], pattern-sinks: [{pattern: 'os.system(...)'}],
     pattern-sanitizers: [{pattern: 'shlex.quote(...)'}]}
YML
semgrep --config "$d/rule.yaml" --quiet --no-git-ignore "$d/app.py"
```

Expected output: `1 Code Finding` pointing at `os.system("echo " + input())` and nothing for the `shlex.quote` line, which is what "the sanitiser constrains the sink's grammar" means in practice.

A failure looks like `0 Code Findings` (the source pattern never matched - `input()` matches the call expression, and the flow still has to reach the sink) or `2 Code Findings`, which means the sanitizer entry was dropped or misspelled and the already-safe call is reported again.
