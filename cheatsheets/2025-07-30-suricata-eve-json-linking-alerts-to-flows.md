EVE JSON is newline-delimited; each record has an `event_type`, and every record for one connection shares a `flow_id`, which is the join key.

| event_type | records | key fields |
|---|---|---|
| `alert` | one per signature match | `alert.signature_id`, `alert.signature`, `alert.category`, `alert.severity`, `alert.action` |
| `flow` | one per connection on close | `flow.state`, `flow.reason`, `flow.pkts_toserver`, `flow.pkts_toclient`, `flow.bytes_toserver`, `bytes_toclient`, `flow.start`, `flow.end` |
| `dns` / `http` / `tls` | one per transaction | `dns.rrname`, `http.hostname`, `tls.sni`, plus `community_id` |
| `fileinfo` | one per extracted file | `fileinfo.filename`, `fileinfo.sha256` |

```bash
jq -c 'select(.event_type=="alert") | {t:.timestamp, flow_id, sig:.alert.signature_id, sev:.alert.severity, src:.src_ip, dst:.dest_ip}' eve.json
jq -r 'select(.event_type=="alert") | .alert.signature_id' eve.json | sort | uniq -c | sort -rn | head
jq -c 'select(.event_type=="flow") | {flow_id, state:.flow.state, reason:.flow.reason, b_toc:.flow.bytes_toclient}' eve.json
```

Gotchas: `flow_id` differs per capture run, so it joins within one `eve.json` and never across files — use `community_id` for that. And tune on `signature_id`, because the human-readable `signature` text changes between ruleset releases.
