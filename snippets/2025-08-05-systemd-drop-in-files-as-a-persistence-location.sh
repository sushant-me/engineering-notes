# systemd drop-in files as a persistence location (2025-08-05)

systemd-delta --type=extended
systemctl cat sshd.service | grep -n '^Exec'
