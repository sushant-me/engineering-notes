WMI persistence lives in three objects in the `root\subscription` namespace, and Sysmon records each one as a separate event.

| artefact | event | query |
|---|---|---|
| `__EventFilter` (the trigger) | 19 | `Get-CimInstance -Namespace root/subscription -ClassName __EventFilter` |
| `__EventConsumer` (the payload) | 20 | `Get-CimInstance -Namespace root/subscription -ClassName __EventConsumer \| Select Name,CommandLineTemplate,ScriptText` |
| `__FilterToConsumerBinding` (the join) | 21 | `Get-CimInstance -Namespace root/subscription -ClassName __FilterToConsumerBinding` |
| the log side | 19,20,21 | `Get-WinEvent -FilterHashtable @{LogName='Microsoft-Windows-Sysmon/Operational';Id=19,20,21}` |
| the repository on disk | - | `Get-ChildItem C:\Windows\System32\wbem\Repository` |

Gotchas: the events are emitted by the Sysmon driver, so a host without Sysmon still holds the subscription objects in the WMI repository and produces no 19/20/21 at all, and the repository file is not readable with a registry or file-system search for command lines.
A binding (21) can be written before the filter and consumer it points at appear in the log, so correlate on the consumer and filter names within a few seconds rather than on log adjacency.
