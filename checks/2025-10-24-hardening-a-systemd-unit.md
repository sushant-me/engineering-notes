**`ProtectSystem=strict`, `ProtectHome`, `PrivateTmp`, `NoNewPrivileges` and `SystemCallFilter=@system-service` are all read back by `systemd-analyze` offline, which verifies the unit and reports every hardening directive it recognised.**

```bash
printf '[Service]\nExecStart=/bin/true\nUser=app\nProtectSystem=strict\nProtectHome=yes\nPrivateTmp=yes\nNoNewPrivileges=yes\nRestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX\nSystemCallFilter=@system-service\nMemoryMax=512M\n' > /tmp/demo.service
systemd-analyze verify /tmp/demo.service
systemd-analyze security --offline=true /tmp/demo.service | grep -E 'ProtectSystem=|NoNewPrivileges=|Overall'
```

`verify` prints nothing for a unit it accepts, and `security --offline=true` reports each directive as satisfied with its description — `ProtectSystem=  Service has strict read-only access to the OS file hierarchy`, `NoNewPrivileges=  Service processes cannot acquire new privileges` — then `Overall exposure level for demo.service: 6.5 MEDIUM`.
Failure looks like a `ProtectSystem=` line reported as failing, meaning the directive was misspelled or dropped (and `verify` usually names the unknown setting), or a load error when the file has no `ExecStart` for the service to run.
