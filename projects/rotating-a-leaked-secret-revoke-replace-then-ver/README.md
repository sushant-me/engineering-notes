# leaked-secret-inventory

Inventory a working tree for credential-shaped strings and confirm the rotation of each one, without logging the values it reports.

## What it does

Scans a directory recursively for three concrete patterns — AWS access key ids (`AKIA` plus 16 characters), GitHub tokens (`ghp_` plus 36) and `PASSWORD=` style assignments — then prints the file, the line number and a masked fragment of the match. Raw values are never written to stdout, so a run does not itself become a new leak in your shell history or CI log.

## How to run it

```bash
mask(){ v="$1"; n=${#v}; if [ "$n" -le 8 ]; then printf '%*s' "$n" '' | tr ' ' '*'; else printf '%s***(%d chars)' "${v:0:4}" "$n"; fi; }
grep -rInoE '(AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{36}|[Pp][Aa][Ss][Ss][Ww][Oo][Rr][Dd][[:space:]]*=[[:space:]]*[^[:space:]]{8,})' "${1:-.}" |
  while IFS=: read -r f l m; do printf '%-14s line %-3s %s\n' "$f" "$l" "$(mask "${m##*=}")"; done
```

## Worked example

Given `app.env` containing `DB_PASSWORD=hunter2-not-a-real-secret-9f3a` on line 2 and `ci.py` containing a `ghp_` token on line 1, the run prints:

```
./ci.py        line 1   ghp_***(40 chars)
./app.env      line 2   hunt***(30 chars)
```

Each line is an action item: revoke that value at the provider, reissue it into a secret manager, redeploy, then confirm the old value fails with `401` before deleting the record.

## Limits

Grep matches patterns, not live credentials — a finding is a candidate that still has to be verified against the provider, and a secret in an unusual format will not match at all.
