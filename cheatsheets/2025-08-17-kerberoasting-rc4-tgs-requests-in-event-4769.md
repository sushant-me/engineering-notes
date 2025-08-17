Kerberoasting is one account requesting TGS tickets for many SPNs, and the crackable ones are RC4.

| event | field | value that matters |
|---|---|---|
| 4769 | `TicketEncryptionType` / `Ticket_Encryption_Type` | `0x17` RC4-HMAC, `0x12` AES256, `0x11` AES128 |
| 4769 | `Service_Name` | the SPN that was targeted, not the requesting account |
| 4769 | `TicketOptions` | `0x40810000` is common for these requests |
| 4768 | presence of a TGT | a TGT followed by many 4769 rows is the sequence |
| 4769 | `Status` | `0x0` success; non-zero means the ticket was refused |

```spl
index=wineventlog EventCode=4769 Ticket_Encryption_Type=0x17
| stats dc(Service_Name) as spns values(Service_Name) as targets by Account_Name, src_ip | where spns > 5
```
```sql
SELECT Account_Name, count(DISTINCT Service_Name) spns FROM e4769
 WHERE Ticket_Encryption_Type='0x17' GROUP BY Account_Name HAVING count(DISTINCT Service_Name) > 5;
```

Gotchas: in Splunk the field is hex `0x17`, so a filter on decimal `23` matches nothing. And RC4 is not automatically malicious — an account whose `msDS-SupportedEncryptionTypes` is unset receives RC4 tickets in a normal domain, so the sweep count across distinct SPNs is the signal rather than the etype alone.
