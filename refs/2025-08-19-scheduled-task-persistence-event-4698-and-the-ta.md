Where this is settled: what Windows records when a scheduled task is registered or modified, and the XML that carries the trigger and the action.

- Microsoft Learn, *4698(S, F): A scheduled task was created* — the event fields, including `TaskContent` and the authoring principal.
- Microsoft Learn, *4702(S, F): A scheduled task was updated* — the same shape for modification, which is the quieter of the two in a busy log.
- [MS-TSCH], *Task Scheduler Service Remoting Protocol* — how a task is registered over RPC, which is what `schtasks`, `Register-ScheduledTask` and the COM interface all wrap.
- MITRE ATT&CK T1053.005, *Scheduled Task/Job: Scheduled Task* — the technique and the data sources recommended for detecting it.
- Microsoft Learn, `schtasks` command reference — `/query /fo LIST /v`, `/xml` export and import, and the folder path needed to address a task outside the root.
