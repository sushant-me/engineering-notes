**A process-creation record (4688) carries the command line only when the Include command line audit setting is on, so the event ID alone does not guarantee the evidence is present.**

```powershell
auditpol /get /subcategory:"Process Creation"
Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit' |
  Select-Object ProcessCreationIncludeCmdLine_Enabled
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4688} -MaxEvents 1 |
  Select-Object -ExpandProperty Message
```

The output that confirms it: `Process Creation` reporting `Success and Failure`, `ProcessCreationIncludeCmdLine_Enabled : 1`, and a message containing `Process Command Line:` means the event is both generated and useful.

What failure looks like: `No Auditing` for the subcategory, so 4688 never appears at all, or a record whose process-command-line field is empty, leaving only the image name and making the event useless for deciding whether an Office process spawned PowerShell.
