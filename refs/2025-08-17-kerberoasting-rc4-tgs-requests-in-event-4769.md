- RFC 4120, The Kerberos Network Authentication Service (V5)
  Settles the TGS-REQ and TGS-REP exchange and the ticket structures that Event 4769 reports on.

- RFC 4757, The RC4-HMAC Kerberos Encryption Types Used by Microsoft Windows
  Settles encryption type 23 (0x17) and why an RC4 service ticket is the cheap one to crack offline.

- RFC 3962, Advanced Encryption Standard (AES) Encryption for Kerberos 5
  Settles enctype 17 (0x11, AES128-CTS) and enctype 18 (0x12, AES256-CTS), which a hardened account should be receiving.

- Microsoft Learn, "4769(S, F): A Kerberos service ticket was requested"
  Settles the field list, including that Service_Name is the targeted SPN while Account_Name is the requester.

- Microsoft Learn, "Audit Kerberos Service Ticket Operations"
  Settles the audit subcategory that must be enabled before any 4769 exists to hunt.
