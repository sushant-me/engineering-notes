Asserts that a request carrying both `Content-Length` and `Transfer-Encoding: chunked` leaves different bytes on the wire depending on which header a parser honours - the desync itself.
```bash
python3 - <<'PY'
raw = (b"POST / HTTP/1.1\r\nHost: t\r\nContent-Length: 13\r\n"
       b"Transfer-Encoding: chunked\r\n\r\n0\r\n\r\nSMUGGLED")
head, body = raw.split(b"\r\n\r\n", 1)
cl = int(dict(l.split(b": ", 1) for l in head.split(b"\r\n")[1:])[b"Content-Length"])
seen_by_cl, seen_by_te = body[cl:], body[body.index(b"0\r\n\r\n") + 5:]
assert seen_by_cl == b"" and seen_by_te == b"SMUGGLED", (seen_by_cl, seen_by_te)
print("Content-Length leaves", seen_by_cl, "| chunked leaves", seen_by_te)
PY
```

Needs python3 (standard library only); builds the message in memory, opens no socket and writes nothing.
