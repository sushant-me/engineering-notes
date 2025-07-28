# Zeek conn.log: one row per connection and the uid (2025-07-28)

zeek-cut id.orig_h conn_state < conn.log |
  awk '$2=="S0"{c[$1]++} END{for (i in c) if (c[i]>50) print c[i], i}' | sort -rn
