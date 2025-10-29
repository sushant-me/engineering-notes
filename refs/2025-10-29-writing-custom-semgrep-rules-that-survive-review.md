**Where this is settled**

- **Semgrep documentation, "Pattern syntax"**.
  Settles `$X` metavariables, the `...` ellipsis, `pattern-either`, `pattern-not`, `pattern-inside` and `metavariable-regex` - the combinations that remove false positives.

- **Semgrep documentation, "Rule syntax"**.
  Settles the keys a rule must declare - `id`, `languages`, `severity`, `message` and a pattern - and the `id` that identifies the rule across edits.

- **Semgrep documentation, taint mode** (`pattern-sources`, `pattern-sinks`, `pattern-sanitizers`).
  Settles cross-function dataflow: what plain patterns cannot reach, and how `focus-metavariable` narrows a finding to the argument that matters.

- **Semgrep documentation, "Testing rules"** (`semgrep --test`).
  Settles the `ruleid:` / `ok:` fixture convention and that a rule is expected to ship with both a positive and a negative test before it gates a build.
