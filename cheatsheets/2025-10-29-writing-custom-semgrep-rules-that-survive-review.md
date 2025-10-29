Write the rule against a positive and a negative fixture, give every rule an actionable `message`, and remember that a plain `pattern` only matches what is textually present.

| Element | Use for |
|---|---|
| `pattern` | one syntactic shape; `$X` binds an expression, `...` matches any sequence |
| `patterns` | AND of conditions, usually `pattern` plus `pattern-not` |
| `pattern-either` | OR of alternatives |
| `pattern-not` | kill the false positive you just found |
| `pattern-not-inside` | require the match not to sit inside a known-safe wrapper |
| `metavariable-regex` | constrain `$X`, e.g. `{metavariable: $X, regex: '^(eval\|exec)$'}` |
| `metavariable-comparison` | numeric bounds such as `int($X) < 0` |
| `mode: taint` | `pattern-sources`, `pattern-sinks`, `pattern-sanitizers` for cross-function flow |
| `severity` + `message` | `ERROR`/`WARNING`/`INFO`, and a message that says what to do instead |
| `paths: {exclude: ...}` | keep the rule off fixtures, vendored code and generated files |
| `semgrep --test` | run the rule's own `*.test.yaml` fixtures in CI |
| `semgrep --validate --config r.yaml` | catch a malformed rule before it gates a build |

- A `pattern` matches syntax, not behaviour: `subprocess.$F(..., shell=True, ...)` also matches a constant command that cannot be injected, so pair broad patterns with `pattern-not` or a tighter shape and prove it with a negative fixture.
- Taint mode needs `mode: taint` plus at least one source and one sink; a sanitizer that does not constrain this sink's grammar (for example `html.escape` before `cursor.execute`) appears to clean the flow while the injection remains.
