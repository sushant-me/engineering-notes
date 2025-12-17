A small set of IDs covers most Windows triage; the logon type on 4624 and the command line behind 4688 or Sysmon 1 are what turn an ID into a finding.

| ID | log | meaning |
|---|---|---|
| 4624 / 4625 | Security | logon success / failure; read `LogonType` (2 interactive, 3 network, 4 scheduled task, 5 service, 10 RDP, 11 cached) |
| 4648 / 4672 | Security | explicit credentials used / special privileges assigned to a new logon |
| 4688 | Security | process creation; `CommandLine` appears only with the "include command line" setting |
| 4698 / 4702 | Security | scheduled task created / updated |
| 4720 / 4732 | Security | user created / member added to a security-enabled group |
| 1102 / 4719 | Security | audit log cleared / audit policy changed |
| 7045 | System | service installed |
| 1 / 3 / 11 | Sysmon | process create / network connect / file create |
| 7 / 10 / 19-21 | Sysmon | image load / process access / the WMI subscription triad |

```spl
index=wineventlog EventCode=4688 ParentProcessName IN ("*\\WINWORD.EXE","*\\EXCEL.EXE")
| stats count values(NewProcessName) by ComputerName
```

Gotchas: 4688 is written only when the "Audit Process Creation" policy is enabled, and its command line stays empty unless the separate "Include command line in process creation events" setting is also on, so a blank field is a configuration gap rather than evidence about the process. Sysmon IDs are the detail layer and are simply absent on hosts where Sysmon is not installed.
