1. Alerting on every 4769. Ordinary Kerberos traffic writes thousands of service-ticket events an hour, so a filter of `EventCode=4769` alone produces an alert stream nobody reads; filter on `TicketEncryptionType=0x17` first.

2. Assuming RC4 means Kerberoasting. Services that were never issued an AES key, and accounts with `msDS-SupportedEncryptionTypes` unset, legitimately receive RC4 tickets. Symptom: repeat hits from one service account that turn out to be a scheduled task.

3. Missing that the field names differ between the raw event and the SIEM. The XML carries `Ticket Encryption Type`, Splunk's parser exposes `Ticket_Encryption_Type`, and some parsers keep `TicketEncryptionType`. Symptom: a query returning zero rows against a domain controller that is demonstrably issuing tickets.

4. Reading `Service_Name` as the requester. It holds the SPN that was targeted, while the account that asked is `Account_Name`. Symptom: a hunt that accuses a service account of attacking itself.

5. Trusting volume alone. Many distinct SPNs from one account is a sweep, but a single request for a high-value SPN is the targeted attack, and the useful signal is distinct-SPN count joined with encryption type. Symptom: a sweep threshold set above the one request that mattered.
