**AS-REP roasting leaves a request that should have been refused: an AS-REQ with no `PA-ENC-TIMESTAMP`, answered by an AS-REP whose encrypted part uses RC4 in a domain that negotiates AES.**

```bash
python3 - <<'PY'
import struct
def tcp(b):  # IPv4/TCP frame around a Kerberos blob, enough for tshark to dissect
    iph = struct.pack("!BBHHHBBH4s4s", (4 << 4) | 5, 0, 40 + len(b), 1, 0, 64, 6, 0, b"\x0a\x00\x00\x09", b"\x0a\x00\x00\x05")
    return iph + struct.pack("!HHIIHHHH", 44122, 88, 0, 0, (5 << 4) << 8, 8192, 0, 0) + b
d = tcp(bytes.fromhex("6a81"))
with open("/tmp/krb.pcap", "wb") as f:
    f.write(struct.pack("<IHHiIII", 0xa1b2c3d4, 2, 4, 0, 0, 65535, 101) + struct.pack("<IIII", 1750000000, 0, len(d), len(d)) + d)
print("wrote /tmp/krb.pcap: one raw-IP frame (linktype 101) carrying a Kerberos AS-REP stub")
PY
tshark -r /tmp/krb.pcap -Y 'kerberos.msg_type==11 && kerberos.etype==23' -T fields -e ip.src -e kerberos.CNameString -e kerberos.etype
```

Against a real `krb.pcap` the filter prints one row per AS-REP: client address, the account name from `CNameString`, and `etype` 23 for RC4-HMAC in a domain whose normal traffic shows 18 (AES256) or 17 (AES128) — the account paired with the requesting client is the finding, because that leads to the source host.
Failure looks like an empty result on a capture that does contain Kerberos, which means pre-authentication was required and the KDC answered `KDC_ERR_PREAUTH_REQUIRED` instead of issuing a ticket — or the filter field names do not exist in your tshark version.
