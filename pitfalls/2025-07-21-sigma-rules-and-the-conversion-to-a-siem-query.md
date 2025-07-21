1. Writing a rule against a backend's field names instead of Sigma's own. A rule that puts `EventID` and `Image` directly under `logsource: windows` converts for Splunk's `splunk_windows` pipeline but yields an empty query once a mapper renames fields for another backend. Symptom: a syntactically valid converted search that returns nothing, which reads as absent activity.

2. Trusting `|contains` on a short or common string. `CommandLine|contains: 'http'` and `Image|endswith: '\cmd.exe'` each match enormous volumes of benign activity. Symptom: thousands of alerts a day from a rule that looked precise, disabled before anyone tunes it.

3. Assuming a Sigma rule can express a chain. `condition` combines selections that must match the same event; there is no time window and no join, so "download then execute" cannot be one rule. Symptom: a correlation rule that never fires because no single event contains both halves.

4. Reading `status: experimental` as a statement about accuracy. It records review state, not testing, and `level` is a triage hint no backend enforces. Symptom: an experimental rule with `level: critical` deployed straight into production alerting.

5. Converting without the pipeline for the target platform. Field names, the timestamp field and the index name all differ per backend, and `sigma convert -t splunk` without `-p splunk_windows` leaves Windows field names no index maps. Symptom: valid SPL that matches nothing on a backend receiving the events.
