**The GUID pair, not the PID, reconstructs the process tree: log on to a host with Sysmon and the parent of a process is found by matching `ParentProcessGuid`, never `ParentProcessId`.**

```bash
wevtutil qe Microsoft-Windows-Sysmon/Operational /q:"*[System[(EventID=1)]]" /c:3 /f:text /rd:true |
  findstr /i /c:"ProcessGuid" /c:"ParentProcessGuid" /c:"ParentImage" /c:"CommandLine" /c:"IntegrityLevel"
```

Three records print with all five fields populated, and the `ParentProcessGuid` of a child matches the `ProcessGuid` of the record for the process that launched it. Rebuilding the tree from those strings gives the real ancestry; rebuilding it from `ParentProcessId` can attach the child to an unrelated process that reused the PID.
Failure looks like `Hashes:` present but empty for every record (hash collection off in the Sysmon config), or records with no `ParentProcessGuid` at all, which means the events predate the current Sysmon configuration and cannot be joined to their parents.
