Hardening a unit is mostly a list of allowlists: mount the filesystem read-only, drop ambient privileges, and name the paths, address families and syscalls the service genuinely needs.

```ini
[Service]
User=app
ProtectSystem=strict
ProtectHome=yes
PrivateTmp=yes
NoNewPrivileges=yes
ReadWritePaths=/var/lib/app
RestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX
SystemCallFilter=@system-service
```

```bash
systemd-analyze security my.service      # exposure score with per-directive rationale
systemd-analyze verify /etc/systemd/system/my.service; journalctl -u my.service | grep -iE 'denied|seccomp'
```

Gotchas: `SystemCallFilter` and `RestrictAddressFamilies` are allowlists, so a service that shells out or opens an `AF_NETLINK` socket keeps failing until those are added back - keep `SystemCallLog=` on while tuning and read the denials out of the journal. `ProtectSystem=strict` also makes `/etc` read-only, so a service that writes there needs an explicit `ReadWritePaths=` exception.
