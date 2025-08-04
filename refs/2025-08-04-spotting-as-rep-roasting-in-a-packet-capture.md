Where this is settled: the Kerberos exchange that AS-REP roasting abuses, the encryption type it prefers, and the field names a capture is filtered on.

- RFC 4120, *The Kerberos Network Authentication Service (V5)* — the AS-REQ and AS-REP exchange, and pre-authentication as the step a request can legitimately omit.
- RFC 4757, *The RC4-HMAC Kerberos Encryption Types Used by Microsoft Windows* — etype 23 and why an AS-REP encrypted with it is the material taken offline.
- [MS-KILE], *Kerberos Protocol Extensions* — the Windows behaviour around pre-authentication padata and encryption type negotiation.
- Wireshark display filter reference for the `kerberos` protocol — the exact fields used to select the exchange: `kerberos.msg_type`, `kerberos.etype`, `kerberos.CNameString`.
- MIT Kerberos documentation (`kdc.conf`, `kadmin`) — the `requires_preauth` principal flag whose absence makes the account roastable.
