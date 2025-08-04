# Spotting AS-REP roasting in a packet capture (2025-08-04)

tshark -r krb.pcap -Y 'kerberos.msg_type==11 && kerberos.etype==23' \
  -T fields -e ip.src -e kerberos.CNameString -e kerberos.etype
