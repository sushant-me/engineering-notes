- Semgrep documentation, "Taint mode" — `pattern-sources`, `pattern-sinks`, `pattern-sanitizers`, `pattern-propagators`.
  Settles how a flow is declared, and that a sanitiser counts only where the rule names it on that path.
- CodeQL documentation, "About data flow analysis" and taint tracking — sources, sinks and additional taint steps.
  Settles the model a query author writes against, and why a barrier has to be attached to a specific flow rather than globally.
- MITRE CWE-89 (SQL Injection), CWE-79 (Cross-site Scripting), CWE-78 (OS Command Injection) — the sink grammars.
  Settles that escaping for one grammar says nothing about another, which is what "honest sanitiser" means in practice.
- PostgreSQL documentation, `PQexecParams` (libpq) and "PREPARE"/"EXECUTE" — bound parameters as values.
  Settles why a bound parameter cannot alter the parse tree, unlike a quoted string assembled by concatenation.
- OWASP Top 10 (2021) A03:2021 Injection — the categories that count as untrusted input.
  Settles the scope of a source: request data, files, environment, and output returned by another tool.
