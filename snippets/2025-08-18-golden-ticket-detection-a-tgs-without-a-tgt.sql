# Golden ticket detection: a TGS without a TGT (2025-08-18)

index=wineventlog (EventCode=4769 OR EventCode=4768)
| stats count(eval(EventCode=4768)) as tgt_reqs
        count(eval(EventCode=4769)) as svc_reqs by Account_Name
| where svc_reqs > 0 AND tgt_reqs = 0
