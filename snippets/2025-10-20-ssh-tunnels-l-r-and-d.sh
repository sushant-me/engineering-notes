# SSH tunnels: -L, -R and -D (2025-10-20)

ssh -N -f -o ExitOnForwardFailure=yes \
    -L 127.0.0.1:5432:db.internal:5432 jump-host

ssh -N -D 127.0.0.1:1080 jump-host     # SOCKS5 proxy
curl --socks5-hostname 127.0.0.1:1080 http://internal.service/
