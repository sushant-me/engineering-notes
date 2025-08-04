AS-REP roasting is a request the KDC should have refused, so the capture shows a missing pre-authentication round and a crackable reply.

| on the wire | field and value |
|---|---|
| AS-REQ without pre-auth | no `PA-ENC-TIMESTAMP` in the padata list — `kerberos.msg_type==10` |
| AS-REP issued anyway | `kerberos.msg_type==11`, carrying the encrypted part |
| guessable reply | `kerberos.etype==23` (RC4-HMAC); AES is 18 (AES256) or 17 (AES128) |
| account targeted | `kerberos.CNameString` in the AS-REP |
| requesting host | `ip.src` of the AS-REQ/AS-REP pair |

```bash
tshark -r krb.pcap -Y 'kerberos.msg_type==11' -T fields -e frame.time -e ip.src -e kerberos.CNameString -e kerberos.etype
tshark -r krb.pcap -Y 'kerberos.msg_type==11 && kerberos.etype==23' -T fields -e ip.src -e kerberos.CNameString
tshark -r krb.pcap -Y 'kerberos.msg_type==11 && kerberos.error_code' -T fields -e kerberos.error_code
```

The host-side equivalent is the account's userAccountControl: `UF_DONT_REQUIRE_PREAUTH` is `0x400000` (4194304), visible with `Get-ADUser -Filter 'userAccountControl -band 4194304' -Properties userAccountControl`, so the network finding and the directory state confirm each other.
Gotchas: RC4 etype 23 alone is not proof — a domain with RC4 still enabled for legacy services produces it legitimately — and an empty result means pre-authentication was required, not that no roasting happened; the attacker may have used a different capture point.
