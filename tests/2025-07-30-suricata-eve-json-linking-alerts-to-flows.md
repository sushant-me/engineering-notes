Asserts that every `alert` record in a Suricata `eve.json` carries a `flow_id` and an `alert.signature_id`, and that each alert's `flow_id` also appears on a `flow` record in the same file.

```bash
#!/usr/bin/env bash
set -euo pipefail
EVE=${EVE:-/tmp/eve.json}
[ -s "$EVE" ] || { echo "set EVE to a Suricata eve.json" >&2; exit 2; }
jq -s -e 'map(select(.event_type=="alert")) as $a | ($a|length)>0
  and all($a[]; has("flow_id") and (.alert|has("signature_id")))' "$EVE" >/dev/null \
  || { echo "an alert lacks flow_id or alert.signature_id" >&2; exit 1; }
jq -r 'select(.event_type=="alert")|.flow_id' "$EVE" | sort -u > /tmp/a.flows
jq -r 'select(.event_type=="flow")|.flow_id'  "$EVE" | sort -u > /tmp/f.flows
[ "$(comm -23 /tmp/a.flows /tmp/f.flows | wc -l)" -eq 0 ] \
  || { echo "alert flow_id(s) with no flow record" >&2; exit 1; }
echo ok
```

Environment: bash, `jq`, and an `eve.json` from Suricata 6 or 7 with `EVE` pointing at it. Suricata emits the `flow` record when the flow ends, so an alert belonging to a still-open flow can be unlinked for the few seconds until that record is written.
