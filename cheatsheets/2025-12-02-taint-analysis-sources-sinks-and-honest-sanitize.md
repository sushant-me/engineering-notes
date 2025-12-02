Taint mode marks data entering at a source and follows def-use paths to a sink, and a sanitizer on that path cuts the flow only when it actually constrains the sink's grammar.

| Element | Meaning and example |
|---|---|
| `pattern-sources` | where untrusted data enters: `flask.request.args.get(...)`, `input()`, `sys.argv[...]`, file reads |
| `pattern-sinks` | where it is dangerous: `cursor.execute(...)`, `os.system(...)`, `open(...)`, `innerHTML` |
| `pattern-sanitizers` | a value that is now safe *for a specific sink*: `shlex.quote(...)` for shells, `int(...)` for SQL integers |
| `pattern-propagators` | how taint spreads through your own helpers: `$S.format(...)` from `$S` to `$S` |
| `mode: taint` | required - without it the rule is a plain syntactic pattern and finds no flows |
| `focus-metavariable` | report on the sink argument rather than the whole call |
| `semgrep --pro` | cross-file / deeper interprocedural taint beyond the single-file case |

- Sanitizers are sink-agnostic: semgrep stops the flow at any listed sanitizer, so a global `html.escape` entry silently hides a real SQL injection - scope each sanitizer to the rule that matches its sink.
- Semgrep's OSS taint engine works within one file; flows that leave the file (a helper in another module, a framework adapter, C library internals) need Semgrep Pro or an explicit `pattern-propagator` model.
