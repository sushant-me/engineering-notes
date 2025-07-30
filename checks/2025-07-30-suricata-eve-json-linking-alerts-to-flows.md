**`flow_id` is the join key between an `alert` record and the `flow` record for the same connection, so an alert alone never carries the byte counts or the flow state you need to triage it.**

```bash
cd /tmp && cat > eve.json <<'EOF'
{"timestamp":"2025-07-30T10:00:01.100000+0000","event_type":"alert","flow_id":77001,"src_ip":"10.0.0.9","dest_ip":"10.0.0.5","alert":{"signature_id":2001219,"signature":"ET SCAN Potential SSH Scan","category":"Attempted Information Leak","severity":2,"action":"allowed"}}
{"timestamp":"2025-07-30T10:00:01.900000+0000","event_type":"flow","flow_id":77001,"src_ip":"10.0.0.9","dest_ip":"10.0.0.5","proto":"TCP","app_proto":"failed","flow":{"pkts_toserver":6,"pkts_toclient":0,"bytes_toserver":360,"bytes_toclient":0,"start":"2025-07-30T10:00:00.900000+0000","end":"2025-07-30T10:00:01.900000+0000","state":"closed","reason":"timeout"}}
EOF
jq -r 'select(.event_type=="alert") | "\(.flow_id)\t\(.alert.signature_id)\t\(.alert.signature)\t\(.src_ip)\t\(.alert.action)"' eve.json
jq -r 'select(.event_type=="flow")  | "\(.flow_id)\t\(.flow.state)\t\(.flow.reason)\t\(.flow.bytes_toclient)"' eve.json
```

Both records print with `flow_id` `77001`: the alert line gives `signature_id` 2001219 with `allowed`, and the flow line gives `state=closed`, `reason=timeout` and `bytes_toclient=0`. The zero client-to-server byte count is the missing reply, which is why the alert says scan — the pairing is what makes it interpretable, and `signature_id` is the key to count against when tuning.
Failure looks like an alert whose `flow_id` has no `flow` record at all (the flow was still open at rotation, or flow logging is off), or a rule tuned on `signature` text that then stops matching after a ruleset update.
