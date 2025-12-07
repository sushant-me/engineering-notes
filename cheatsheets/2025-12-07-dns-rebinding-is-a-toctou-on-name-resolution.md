Resolve once, judge the address that came back, then connect to that literal address so the name cannot be resolved again between the check and the use.

| step | call |
|---|---|
| resolve | `socket.getaddrinfo(host, port, type=socket.SOCK_STREAM)` |
| judge | `ipaddress.ip_address(ip).is_global`, plus `is_loopback`, `is_link_local`, `is_private` |
| connect | `http.client.HTTPConnection(ip, port, timeout=5)` |
| keep the name | send `Host: <host>` explicitly on the request |
| watch the window | `dig +ttlunits +noall +answer <host>` shows how fast the answer may change |

Gotchas: `requests` and most HTTP clients resolve the hostname again for a new connection and follow redirects to a fresh name, so a validation performed once in application code pins nothing on its own.
A forward proxy, or a virtual host that routes on the `Host` header, can still reach a different backend than the address you approved, so the check and the connection have to live in the same layer.
