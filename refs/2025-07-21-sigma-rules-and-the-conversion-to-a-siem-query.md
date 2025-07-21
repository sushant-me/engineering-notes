- Sigma rule specification, SigmaHQ/sigma-specification — the normative YAML schema: `title`, `logsource`, `detection`, `condition`, `level`, `status`.
  Settles the field set and the modifier grammar (`|contains`, `|endswith`, `|re`, `|all`), which is what every converter is entitled to assume.
- pySigma and its `sigma` CLI, SigmaHQ/pySigma — the reference implementation of `sigma convert -t <backend> -p <pipeline>`.
  Settles how a rule becomes a backend query and where field renaming belongs: in the pipeline, never in the rule.
- SigmaHQ/sigma rule repository, including `rules-emerging-threats` — the maintained community ruleset.
  Settles the approved idioms per logsource and supplies a false-positive baseline to compare a new rule against.
- Microsoft Sysmon documentation, "Sysmon Event ID 1" — the event schema behind the `process_creation` logsource.
  Settles what the generic field names resolve to on Windows: `Image`, `CommandLine`, `ParentImage`, `Hashes`.
- Microsoft Learn, security auditing event 4688 — process creation as recorded in the Security log rather than Sysmon.
  Settles the second mapping for the same logsource, whose field names differ and whose command line is optional.
