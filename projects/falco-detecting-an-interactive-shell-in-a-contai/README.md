# falco-shell-triager

Reduce a stream of Falco JSON alerts to the rows that matter: rule, priority, container id and the command or file that triggered it.

## What it does

Reads Falco's `json_output` records and groups them by `(rule, priority, container.id)`, keeping one example payload per group. On a workload that never normally opens a shell, the `Shell spawned in container` group with a `bash -i` or `sh` example is the tripwire; a container id that appears across several rules is a compromised workload rather than an isolated alert.

## How to run it

```bash
# capture alerts in JSON form
falco -o json_output=true -o json_include_output_property=true 2>/dev/null | tee /tmp/falco.json

# group by rule, priority and container
jq -r '[.rule, .priority, .output_fields["container.id"], (.output_fields["proc.cmdline"] // .output_fields["fd.name"] // "-")] | @tsv' /tmp/falco.json |
  awk -F'\t' '{k=$1"|"$2"|"$3; c[k]++; ex[k]=$4} END{for(k in c){split(k,a,"|"); printf "%2d  %-30s %-8s %-12s %s\n", c[k], a[1], a[2], a[3], ex[k]}}' | sort -rn

# rule totals only
jq -r '[.rule, .priority] | @tsv' /tmp/falco.json | sort | uniq -c | sort -rn
```

## Worked example

Three records — two shells and one sensitive-file read, all in container `3f2a1b9c0d4e` — produce:

```
 2  Shell spawned in container     Notice   3f2a1b9c0d4e sh
 1  Read sensitive file untrusted  Warning  3f2a1b9c0d4e /etc/shadow
```

The example column keeps the last payload seen for the group (`sh`, not the earlier `bash -i`), and the second command shows the rule totals as `2 Shell spawned in container` and `1 Read sensitive file untrusted`. Pair the container id with `docker inspect` or the pod spec to get the image and the workload name.

## Limits

Groups by the truncated hex container id, which is not stable across restarts of the same workload, and an individual shell that ran before Falco's probe attached leaves no record at all.
