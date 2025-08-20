**WMI persistence needs three objects in `root\subscription`, so the evidence is the triple: an `__EventFilter` with a valid WQL query, an event consumer carrying the payload, and the `__FilterToConsumerBinding` that joins them.**

```bash
python3 - <<'PY'
filter_query = ("SELECT * FROM __InstanceModificationEvent WITHIN 60 WHERE TargetInstance ISA "
                "'CIM_DataFile' AND TargetInstance.Name = 'C:\\\\Users\\\\Public\\\\svc.exe'")
consumer = {"Class": "CommandLineEventConsumer", "Name": "Updater",
            "Payload": "C:\\\\Windows\\\\System32\\\\cmd.exe /c C:\\\\Users\\\\Public\\\\svc.exe"}
binding = {"Filter": '__EventFilter.Name="Updater"', "Consumer": 'CommandLineEventConsumer.Name="Updater"'}
print("consumer class:", consumer["Class"], "| payload:", consumer["Payload"])
print("bound triple:", consumer["Name"] in binding["Filter"] and consumer["Name"] in binding["Consumer"],
      "| file-watch query:", "TargetInstance ISA" in filter_query,
      "| user-writable payload:", "Users\\\\Public" in consumer["Payload"] or "%TEMP%" in consumer["Payload"])
PY
```

The parser prints `consumer class: CommandLineEventConsumer` and then `bound triple: True | file-watch query: True | user-writable payload: True` — the three properties that make this a persistence mechanism rather than an inventory object. On a live host the same fields come out of `Get-WmiObject -Namespace root\subscription -Class __EventConsumer | Select-Object Name, CommandLineTemplate, ScriptText`.
Failure looks like judging the query string in isolation — `SELECT * FROM __InstanceModificationEvent WITHIN 60` is what every management agent uses — or missing an `ActiveScriptEventConsumer`, whose payload sits in `ScriptText` instead of `CommandLineTemplate`; a 21 with no matching 19 and 20 from the same source is the orphan to explain.
