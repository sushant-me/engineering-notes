# journalctl field filters instead of grep (2025-07-19)

journalctl --since "2025-07-19 00:00" _SYSTEMD_UNIT=sshd.service -o json
journalctl _PID=1234 -n 50 --no-pager
