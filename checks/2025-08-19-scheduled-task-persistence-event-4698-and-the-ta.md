**Event 4698 carries the task XML, and the suspicion is in that XML: an action running from `%APPDATA%`, `%TEMP%` or `C:\Users\Public`, an encoded argument, or a trigger that repeats indefinitely.**

```bash
python3 - <<'PY'
import xml.etree.ElementTree as ET
ns = {"t": "http://schemas.microsoft.com/windows/2004/02/mit/task"}
r = ET.fromstring("""<Task xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task" version="1.2">
<RegistrationInfo><Author>CORP\\alice</Author></RegistrationInfo>
<Triggers><LogonTrigger><Enabled>true</Enabled><Repetition><Interval>PT1M</Interval><Duration>P0D</Duration></Repetition></LogonTrigger></Triggers>
<Actions><Exec><Command>%APPDATA%\\svc.exe</Command><Arguments>-EncodedCommand SQBFAFgA</Arguments></Exec></Actions></Task>""")
g = lambda p: r.find(p, ns).text
cmd, args, dur = g(".//t:Actions/t:Exec/t:Command"), g(".//t:Actions/t:Exec/t:Arguments"), g(".//t:Triggers/t:LogonTrigger/t:Repetition/t:Duration")
flags = [n for n, hit in (("system-path action", any(p in cmd for p in ("%APPDATA%", "%TEMP%", "Users\\Public"))),
                          ("encoded argument", "-Encoded" in args), ("indefinite repetition", dur == "P0D")) if hit]
print("author:", g(".//t:RegistrationInfo/t:Author"), "| command:", cmd, "| args:", args, "| duration:", dur)
print("findings:", flags)
PY
wevtutil qe Security /q:"*[System[(EventID=4698 or EventID=4702)]]" /c:5 /f:text /rd:true    # Windows: 4698 registers, 4702 updates
```

The parser prints the author, the `%APPDATA%` command, the `-EncodedCommand` argument and `P0D` (repeat forever), then `findings: ['system-path action', 'encoded argument', 'indefinite repetition']` — the combination worth escalating, not any single line. The same XML sits on disk at `C:\Windows\System32\Tasks\<TaskName>`, so the file survives event-log rollover.
Failure looks like reading only the event's message text and missing the XML body, or alerting on `PT1M` repetition alone, which legitimate updater tasks also use — the path and the argument are what separate them. A 4702 on a long-standing vendor task whose action path changed is more interesting than a brand-new task with a plausible name.
