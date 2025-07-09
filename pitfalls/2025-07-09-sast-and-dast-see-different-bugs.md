1. **Reading a static hit as a confirmed bug.** The sink may sit behind a feature flag, an unreachable branch or a test-only entry point, so the finding needs reachability evidence before it is a bug.
   Symptom: the report reproduces nowhere, and the triage argument becomes about the scanner rather than the code.
2. **Reading a clean dynamic scan as coverage.** DAST exercises only the requests it sends, so authenticated flows, flagged paths and multi-step states stay untested.
   Symptom: the baseline scan passes and a hand-crafted authenticated request to the same endpoint returns data it should not.
3. **Filing scanner payloads as findings.** Reflected marker strings and error pages that the scanner itself provoked look like XSS or stack-trace leakage.
   Symptom: the "confirmed" injection appears only in requests that carry the scanner's own payload, and disappears when the payload is replaced.
4. **Scaling one tool's results by intuition about the other.** The two see different classes - data flow across files versus live configuration, headers and authentication behaviour - so neither output is a superset.
   Symptom: a fixed static finding reappears as a runtime bug, and a closed runtime finding reappears in the next static scan.
5. **Never reconciling the two lists.** The same root cause is filed twice and the backlog is scored on raw counts, so duplicate classes dominate the numbers.
   Symptom: the same sink appears as a SAST finding and a DAST finding at different severities, owned by different people.
