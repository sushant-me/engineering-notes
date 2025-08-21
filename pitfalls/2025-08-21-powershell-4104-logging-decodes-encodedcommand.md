1. Reading one 4104 as the whole script. Long scripts are split into fragments that share a `ScriptBlockId` and are ordered by `MessageNumber`, so a single event is often a middle fragment and the payload looks truncated mid-statement.

2. Assuming 4104 is switched on. It needs the "Turn on PowerShell Script Block Logging" policy and is off by default, so a host can hold process-creation records with `-EncodedCommand` in the command line and nothing decoded anywhere.

3. Hunting base64 in `ScriptBlockText`. The event carries the decoded script, while the encoded argument stays in the process command line, so searching 4104 for `FromBase64String` misses the invocation that produced it.

4. Forgetting the v2 engine. `powershell.exe -Version 2` runs a separate engine whose script blocks are not recorded unless that engine's logging is enabled, so a host with 4104 on goes quiet for those sessions.

5. Ignoring the volume. Script block logging writes kilobytes per block, and on a busy host the operational log rolls over within hours, leaving the gap exactly where the interesting session was.
