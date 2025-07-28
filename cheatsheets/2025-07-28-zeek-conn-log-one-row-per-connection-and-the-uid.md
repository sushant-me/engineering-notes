`conn.log` is tab-separated with a `#fields` header, one row per connection, and the `uid` column is the join key into every other log Zeek writes.

| field | meaning |
|---|---|
| `uid` | per-connection identifier, also present in `http.log`, `dns.log`, `ssl.log`, `files.log` |
| `id.orig_h` / `id.orig_p` | originator address and port |
| `id.resp_h` / `id.resp_p` | responder address and port |
| `proto` | `tcp`, `udp` or `icmp` |
| `conn_state` | `S0` no reply, `REJ` rejected, `SF` normal close, `RSTO` originator reset, `OTH` midstream |
| `orig_bytes` / `resp_bytes` | payload counters, written when the connection ends |
| `duration` | seconds; `-` while the connection is still open |

```bash
zeek-cut id.orig_h id.resp_h conn_state duration < conn.log | head
zcat conn.log.gz | zeek-cut uid conn_state orig_bytes
```

Gotcha: `zeek-cut` reads the `#fields` line from its input, so passing the log through `grep` first makes it guess the column positions; `-` is not zero, and byte counters stay empty until the connection closes.
