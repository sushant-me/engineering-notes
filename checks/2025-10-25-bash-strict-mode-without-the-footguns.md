**`set -e` is not a general error trap: it exempts any command whose status is tested, and only `pipefail` makes a pipeline fail when a non-final stage does.**

```bash
bash -c 'set -euo pipefail; false | true; echo "after pipeline"'; echo "pipefail status=$?"
bash -c 'set -e; if false; then :; fi; echo "if-body exempt"'; echo "status=$?"
bash -c 'set -u; echo "${MISSING:-fallback}"'; bash -c 'set -u; echo "$MISSING"'; echo "unset status=$?"
```
The first command prints only `pipefail status=1` — the failing left-hand stage aborts the shell before `echo` runs — while the second prints `if-body exempt` with `status=0`, and the third prints `fallback` followed by a `MISSING: unbound variable` error on stderr and a non-zero status (127 on bash 5.3).
Failure looks like a pipeline whose first stage fails but the script carries on to `status=0` (`pipefail` missing) or an unset variable expanding to an empty string with `status=0` (`-u` missing), both of which let a misconfigured run continue as though it had succeeded.
