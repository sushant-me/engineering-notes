**A pattern that matches syntactically over-matches; adding `pattern-not` and running the rule against a negative fixture is what stops it firing on safe code - and `semgrep --validate` is what stops a malformed rule reaching a build.**

```bash
d=$(mktemp -d)
printf 'import subprocess\nsubprocess.run(user_input, shell=True)\nsubprocess.run("ls -l", shell=True)\n' > "$d/app.py"
cat > "$d/rule.yaml" <<'YML'
rules:
  - {id: python-subprocess-shell-true, languages: [python], severity: ERROR, message: "shell=True executes a shell; pass a list of arguments instead.",
     patterns: [{pattern: 'subprocess.$F(..., shell=True, ...)'}, {pattern-not: 'subprocess.$F("...", shell=True, ...)'}]}
YML
semgrep --validate --config "$d/rule.yaml" && semgrep --config "$d/rule.yaml" --quiet --no-git-ignore "$d/app.py"
```

Expected output: `Configuration is valid - found 0 configuration error(s), and 1 rule(s).` then `1 Code Finding` pointing at the `subprocess.run(user_input, shell=True)` line; the constant-string call on the next line is not reported because `pattern-not` excludes it.

A failure looks like `2 Code Findings` - `pattern-not` was dropped, or its `"..."` literal stopped matching - or a `PatternParseError` from `--validate`; note that semgrep matches string literals exactly, so the exclusion has to be a literal pattern or a `metavariable-regex`, never a bare regex.
