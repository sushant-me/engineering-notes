Event 4104 in `Microsoft-Windows-PowerShell/Operational` holds the script text after PowerShell has parsed it, so a `-EncodedCommand` argument appears decoded; it is enabled by the "Turn on PowerShell Script Block Logging" policy and is off by default.

| field | meaning |
|---|---|
| `ScriptBlockText` | the decoded script body; one fragment per event for long scripts |
| `ScriptBlockId` | groups every fragment of one script block |
| `MessageNumber` / `MessageTotal` | fragment ordering, and how many fragments exist |
| `Path` | empty when the script came from `-EncodedCommand` or the console |

```powershell
Get-WinEvent -LogName Microsoft-Windows-PowerShell/Operational -MaxEvents 50 |
  Where-Object Id -eq 4104 | Select-Object -Expand Message
wevtutil qe Microsoft-Windows-PowerShell/Operational "/q:*[System[(EventID=4104)]]" /f:text /c:20
```

Gotcha: a single 4104 is frequently one fragment, so reassemble by `ScriptBlockId` ordered by `MessageNumber` before reading it; 4103 is module logging and 4104 is script block logging.
