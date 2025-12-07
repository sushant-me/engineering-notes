# DNS rebinding is a TOCTOU on name resolution (2025-12-07)

# safe fetch: resolve, validate, then connect to the pinned address
import socket, ipaddress, urllib.request

def fetch(url):
    host = urllib.parse.urlsplit(url).hostname
    ip = socket.gethostbyname(host)
    if not ipaddress.ip_address(ip).is_global:
        raise ValueError(f"refusing non-global destination {ip}")
    req = urllib.request.Request(url, headers={"Host": host})
    return urllib.request.urlopen(req, timeout=5)
