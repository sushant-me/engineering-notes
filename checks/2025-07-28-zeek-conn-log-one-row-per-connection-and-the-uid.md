**`conn.log` is keyed by `uid`, and `conn_state` alone triages a capture: a host with a long run of `S0` rows never received a reply, which is a scan or a silent firewall drop.**

```bash
cd /tmp && { printf '#separator \\x09\n'
printf '#fields\tid.orig_h\tid.orig_p\tid.resp_h\tid.resp_p\tproto\tconn_state\tduration\torig_bytes\tuid\n'
printf '10.0.0.9\t44122\t10.0.0.5\t22\ttcp\tS0\t-\t-\tC1a\n'
printf '10.0.0.9\t44123\t10.0.0.5\t23\ttcp\tS0\t-\t-\tC1b\n'
printf '10.0.0.9\t44124\t10.0.0.5\t445\ttcp\tREJ\t0.001\t0\tC1c\n'
printf '10.0.0.7\t50111\t10.0.0.80\t443\ttcp\tSF\t42.1\t1832\tC1d\n'; } > conn.log
awk -F'\t' '!/^#/ && $6=="S0"{c[$1]++} END{for (i in c) if (c[i]>1) print c[i], i}' conn.log | sort -rn
awk -F'\t' '!/^#/{print $6, $1, $9}' conn.log
```

The rollup prints `2 10.0.0.9` and the second command prints one `uid` per row — `S0 10.0.0.9 C1a`, `S0 10.0.0.9 C1b`, `REJ 10.0.0.9 C1c`, `SF 10.0.0.7 C1d`. Those same `uid` strings appear in `http.log`, `dns.log` and `ssl.log` for the same connections, which is what makes `uid` the join key; with the real `zeek-cut id.orig_h conn_state < conn.log` the same awk expression gives the same answer.
Failure looks like empty byte counters on an `SF` row that has not closed yet (counters populate at close), or a `zeek-cut` error naming a missing field, which means the log came from a Zeek version with a different field set.
