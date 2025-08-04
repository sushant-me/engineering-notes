1. Filtering the capture on an account name. Roasting an account that is not on the watchlist produces no hits, so the capture is cleared.
   Symptom: an account-name filter returns nothing while `kerberos.msg_type==11` shows a steady stream of AS-REPs.
2. Treating any AS-REP as suspicious. Every Kerberos logon produces one, so without the matching AS-REQ the reply is ordinary traffic.
   Symptom: the rule fires on every workstation logon and is disabled within a week.
3. Reading etype 23 as proof. RC4 is still negotiated in some trusts for compatibility, so the encryption type alone does not establish a roast.
   Symptom: an analysis that stops at "RC4 is enabled here" without comparing the reply against the account's other tickets.
4. Reporting the account and not the requester. The AS-REP names the target, but the source of the AS-REQ is what leads to a host.
   Symptom: a finding that names a service account with no machine to go and examine.
5. Summarising from packet counts. The distinguishing detail is the padata list of the request, not the volume of Kerberos packets.
   Symptom: an incident note saying Kerberos traffic was present, with nothing that separates a roast from a logon.
