Event 4698 registers a task, 4702 updates one, 4699 deletes one, and the event body carries the whole task XML — the XML is where the suspicion lives.

| element | suspicious value |
|---|---|
| `Actions/Exec/Command` | `%APPDATA%`, `%TEMP%`, `C:\Users\Public`, a UNC path |
| `Actions/Exec/Arguments` | `-EncodedCommand`, `-w hidden`, `FromBase64String`, a remote URL |
| `Triggers/*/Repetition/Duration` | `P0D` repeats indefinitely; `Interval` `PT1M` is aggressive |
| `Principals/Principal/RunLevel` | `HighestAvailable` for a user-writable action |
| `RegistrationInfo/Author` | a principal that does not normally author tasks |

```powershell
wevtutil qe Security /q:"*[System[(EventID=4698 or EventID=4702 or EventID=4699)]]" /c:5 /f:text /rd:true
schtasks /query /fo LIST /v | findstr /i /c:"TaskName" /c:"Task To Run" /c:"Run As User"
Get-ScheduledTask | Where-Object {$_.Actions.Execute -match 'AppData|Temp|Public'} |
  Select-Object TaskName, TaskPath, @{n='Exec';e={$_.Actions.Execute}}, @{n='Args';e={$_.Actions.Arguments}}
```

The same XML is stored on disk at `C:\Windows\System32\Tasks\<TaskName>`, so the file survives event-log rollover and can be hashed and diffed independently of the events.
Gotchas: 4702 is the quieter event — a long-standing vendor task whose action path changed is more interesting than a new task with a plausible name. And an alert on repetition interval alone fires on ordinary updater tasks, so pair it with a user-writable action path.
