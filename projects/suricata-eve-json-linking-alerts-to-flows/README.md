# eve-flow-links

Summarise Suricata `eve.json` alerts by `signature_id` and resolve each alert's `flow_id` against the `flow` records that carry the byte counts and flow state.

## What it does

Two passes over the same newline-delimited file. The first counts alerts per `signature_id`, which is the number you need before writing a detection on top of a ruleset that is noisy by default. The second extracts one `flow_id -> bytes_toclient state` map from the `flow` records and looks up each alert, printing `unmatched` when no flow record exists — a long-lived or still-open connection has not written one yet.

## How to run it

```bash
jq -r 'select(.event_type=="alert") | .alert.signature_id' eve.json | sort | uniq -c | sort -rn
jq -r 'select(.event_type=="flow") | [.flow_id, (.flow.bytes_toclient|tostring), .flow.state] | @tsv' eve.json > /tmp/flows.tsv
jq -r 'select(.event_type=="alert") | [.flow_id, .alert.signature_id, .src_ip, .dest_ip] | @tsv' eve.json |
while IFS=$'\t' read -r fid sig src dst; do
  f=$(awk -F'\t' -v i="$fid" '$1==i{print $2" "$3}' /tmp/flows.tsv)
  printf '%s %s %s -> %s | flow: %s\n' "$fid" "$sig" "$src" "$dst" "${f:-unmatched}"
done
```

## Worked example

With two alerts on `signature_id` 2001219 (`ET SCAN Potential SSH Scan`) and a flow record for only the first one, the count pass prints `2 2001219` and the join prints:

```
77001 2001219 10.0.0.9 -> 10.0.0.5 | flow: 0 closed
77002 2001219 10.0.0.9 -> 10.0.0.5 | flow: unmatched
```

`bytes_toclient=0` with `state=closed` is the missing reply that makes the scan interpretation concrete; the second alert is real but its evidence is absent from this capture.

## Limits

`flow_id` is assigned per Suricata run, so the join works inside one `eve.json` only — use `community_id` to correlate across rotated files.
