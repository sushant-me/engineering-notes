**A forged TGT is indistinguishable from a real one in the ticket itself, so the evidence is the correlation: service tickets for an account with no TGT request in the same window.**
```bash
python3 - <<'PY'
events = [("alice", 4768), ("alice", 4769), ("svc-backup", 4769), ("svc-backup", 4769)]
tgt = {a for a, e in events if e == 4768}
svc = {a: sum(1 for x, e in events if x == a and e == 4769) for a, _ in events}
print("TGS without TGT:", {a: n for a, n in svc.items() if a not in tgt})
PY
```

It prints `TGS without TGT: {'svc-backup': 2}` - the one account taking service tickets with no 4768 beside it - which is the shape the SIEM rule flags.
Failure looks like counting 4769 without joining to 4768 per account, so every logon is a candidate and the account with a genuinely missing TGT is lost in the noise.
