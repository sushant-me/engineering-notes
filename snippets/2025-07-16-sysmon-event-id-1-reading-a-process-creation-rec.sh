# Sysmon Event ID 1: reading a process-creation record (2025-07-16)

wevtutil qe Microsoft-Windows-Sysmon/Operational \
  /q:"*[System[(EventID=1)]]" /c:5 /f:text /rd:true
