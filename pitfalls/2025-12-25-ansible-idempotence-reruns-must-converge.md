1. `command` and `shell` with no guard. They always run and always report changed unless `creates`, `removes` or `changed_when` is supplied.
   Symptom: a task whose changed count equals the number of runs, with duplicated users or appended lines.
2. Using `creates` on a task that must update. The task is skipped once the path exists, so later content changes never land.
   Symptom: a file keeps its first content forever and template edits appear to have no effect.
3. `changed_when` written as a constant. `changed_when: false` on a task that did change state hides drift from `--check` and from handlers.
   Symptom: a configuration change that never notifies the service restart handler.
4. Comparing shell output as a string. `changed_when` on stdout containing whitespace or a locale-dependent message flips between hosts.
   Symptom: the same play reports changed on some hosts and ok on others, with identical state on disk.
5. Freshly generated values. A variable produced by a lookup with no stored file differs on every run, so the module writes every time.
   Symptom: a credential task reporting changed on every play while nothing else about the host has moved.
