1. Hunting only Event 4698: a task that already existed and was modified produces 4702, which is the quieter route for someone inheriting a plausible task name.
   Symptom: no new task registrations in the log while a task's action now points somewhere new.
2. Reading the event and not the XML: the `TaskContent` field carries the triggers and the action, while the surrounding metadata says almost nothing about what will run.
   Symptom: an alert with a plausible name and an author of `SYSTEM`, and no record of the command line anywhere in the ticket.
3. Trusting the event log to still hold it: 4698 volume is high and the Security log rolls over, while `C:\Windows\System32\Tasks` keeps the XML on disk.
   Symptom: the event has aged out of `wevtutil` while the task XML is still readable, so the registration time is the one thing missing from the timeline.
4. Dating the persistence from its trigger: a trigger set to run at logon and repeat indefinitely fires many times, and 4698 describes the trigger rather than the runs.
   Symptom: an investigation pinned to the registration minute for an action that in fact executed for weeks.
