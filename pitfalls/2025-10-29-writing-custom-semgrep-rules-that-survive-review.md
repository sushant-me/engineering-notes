1. Writing a pattern that does not parse in the target dialect. `subprocess.$F(..., shell=True)` is valid Python but not valid in another grammar, and Semgrep reports a rule error rather than "no match"; the symptom is `Invalid pattern` notices that are easy to mistake for a clean scan.

2. Using `pattern-not` that excludes the true positives. Excluding every literal first argument also excludes the benign allow-list you meant to keep, so the rule survives review by matching nothing; the symptom is zero findings against the positive fixture.

3. Reaching for a pattern where taint is required. A textual pattern cannot follow a value through an assignment or a function boundary, so the rule matches only the adjacent call and reports the flow as absent.

4. Omitting `paths` and `exclude`. A rule that scans vendored dependencies and test fixtures produces a wall of findings and gets switched off rather than triaged; the symptom is matches outside the directory the rule was written for.

5. Setting a severity that never gates. `--error` fails a run on `ERROR` only, so a rule that should block a release and is marked `WARNING` or `INFO` never stops the merge, which is the symptom: the rule exists and the bad code still ships.
