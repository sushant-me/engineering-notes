# JA3: fingerprinting a TLS client from its ClientHello (2025-08-01)

tshark -r capture.pcap -Y 'tls.handshake.type==1' -T fields \
  -e ip.src -e tls.handshake.ja3 | sort -u
