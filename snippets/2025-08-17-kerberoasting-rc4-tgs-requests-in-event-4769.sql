# Kerberoasting: RC4 TGS requests in Event 4769 (2025-08-17)

index=wineventlog EventCode=4769 Ticket_Encryption_Type=0x17
| stats dc(Service_Name) as spns values(Service_Name) as targets by Account_Name, src_ip
| where spns > 5
