Event ID 1 is written when a process starts; read it for the image and command line, the parent pair, the account, and the GUID pair that survives PID reuse.

```powershell
Get-WinEvent -LogName Microsoft-Windows-Sysmon/Operational -MaxEvents 20 |
  Where-Object Id -eq 1 | ForEach-Object {
    ([xml]$_.ToXml()).Event.EventData.Data | Format-Table Name, '#text' }
```

| field | what it settles |
|---|---|
| `Image` | the executable that started |
| `CommandLine` | what it was asked to do - the actionable part of the record |
| `ParentImage` / `ParentCommandLine` | who launched it |
| `ProcessGuid` / `ParentProcessGuid` | joins child to parent when a PID has been reused |
| `User` / `IntegrityLevel` | account, and token level (`System` versus `Medium`) |
| `UtcTime` / `Hashes` | ordering, and SHA256 when hash collection is enabled |

Gotchas: `Hashes` is empty unless the Sysmon configuration enables hash collection for process creation, so a blank field is a configuration gap rather than evidence that no hash exists. Windows reuses PIDs, so `ParentProcessId` can already point at an unrelated process by the time the log is read - join on the GUID pair - and the order of the `EventData` values varies with the Sysmon schema, so index them by `Name`, never by position.
