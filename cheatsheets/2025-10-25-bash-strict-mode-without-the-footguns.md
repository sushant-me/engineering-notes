`set -Eeuo pipefail` exits on any unchecked failure, errors on an unset variable, and makes a pipeline fail when any stage fails.

```bash
#!/usr/bin/env bash
set -Eeuo pipefail              # -E: ERR trap inherited by functions and subshells
IFS=$'\n\t'                     # stop word splitting on spaces
shopt -s inherit_errexit        # $() subshells keep -e
tmp="$(mktemp -d)"; readonly tmp
trap 'rm -rf "$tmp"' EXIT
trap 'echo "failed at line $LINENO" >&2' ERR
```

- `set -e` does not fire on a command whose status is tested: `if cmd; then`, `cmd || true`, `while cmd`, and anything inside a `&&`/`||` list.
- `pipefail` returns the status of the last stage that failed, so `producer | head` can still exit non-zero on SIGPIPE.
- `set -u` fails on an unset variable, so `${VAR:-}` is needed where empty is legal; `${#arr[@]}` is fine on a declared-but-empty array in bash 4.4+.

Gotcha: `((count++))` returns status 1 when the old value was 0, so under `set -e` the first increment aborts the script; use `count=$((count+1))` or `((++count))`.
