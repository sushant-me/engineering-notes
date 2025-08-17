**A Kerberoasting run shows as one account requesting many distinct SPNs with RC4 encryption inside a domain that negotiates AES; the sweep count is the signal, not any single 4769.**

```bash
python3 - <<'PY'
import sqlite3
c = sqlite3.connect(":memory:")
c.execute("CREATE TABLE e4769 (Account_Name TEXT, Service_Name TEXT, Ticket_Encryption_Type TEXT)")
svcs = ["MSSQLSvc/sql1:1433","HTTP/intranet","cifs/fs1","Termsrv/dc1","MSSQLSvc/sql2:1433","LDAP/dc1","WSMAN/dc1"]
c.executemany("INSERT INTO e4769 VALUES (?,?,?)",
              [("svc-backup", s, "0x17") for s in svcs] + [("svc-backup", "cifs/fs1", "0x12"), ("alice", "cifs/fs1", "0x12")])
for a, n in c.execute("SELECT Account_Name, count(DISTINCT Service_Name) spns FROM e4769 "
                      "WHERE Ticket_Encryption_Type='0x17' GROUP BY Account_Name HAVING count(DISTINCT Service_Name) > 5"):
    print(a, "distinct_spns", n, "| all events parsed:", c.execute("SELECT count(*) FROM e4769").fetchone()[0])
print("accounts below the sweep threshold:", c.execute("SELECT count(DISTINCT Account_Name) FROM e4769").fetchone()[0] - 1)
PY
```

The query returns exactly one row — `svc-backup distinct_spns 7` — while `alice`'s AES256 requests for a single SPN are excluded; the second print shows one other account in the data. On a domain controller the same logic is `index=wineventlog EventCode=4769 Ticket_Encryption_Type=0x17 | stats dc(Service_Name) as spns values(Service_Name) as targets by Account_Name, src_ip | where spns > 5`.
Failure looks like filtering on `Ticket_Encryption_Type=23`, the decimal form, which matches nothing because the event field is hex `0x17`; and RC4 alone is not proof, since a service account whose `msDS-SupportedEncryptionTypes` is unset legitimately receives RC4 tickets.
