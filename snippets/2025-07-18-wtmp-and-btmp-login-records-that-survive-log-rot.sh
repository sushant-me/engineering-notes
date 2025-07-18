# wtmp and btmp: login records that survive log rotation (2025-07-18)

last -F -i -n 10
utmpdump /var/log/wtmp | tail -20
