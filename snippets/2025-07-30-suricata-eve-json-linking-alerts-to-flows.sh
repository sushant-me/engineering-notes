# Suricata EVE JSON: linking alerts to flows (2025-07-30)

jq -c 'select(.event_type=="alert")
       | {t: .timestamp, flow_id, sig: .alert.signature,
          src: .src_ip, dst: .dest_ip}' eve.json
