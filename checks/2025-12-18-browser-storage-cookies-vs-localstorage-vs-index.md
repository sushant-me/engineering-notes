**A cookie marked `HttpOnly` is never visible to page script while `localStorage` is fully readable by any script on the origin - served from one local page, `document.cookie` shows only the non-HttpOnly cookie.**

```bash
timeout 20 python3 -c '
from http.server import BaseHTTPRequestHandler as B,HTTPServer as S
def do_get(s):
 s.send_response(200)
 for c in ("js=visible; Path=/","sess=hidden; HttpOnly; SameSite=Lax; Path=/"): s.send_header("Set-Cookie",c)
 s.send_header("Content-Type","text/html"); s.end_headers()
 s.wfile.write(b"<title>t</title><script>localStorage.setItem(\"access_token\",\"tok-123\");document.title=\"cookie=\"+document.cookie+\" ls=\"+localStorage.getItem(\"access_token\")</script>")
S(("127.0.0.1",8791),type("H",(B,),{"do_GET":do_get})).handle_request()' &
sleep 1
timeout 40 chromium --headless --disable-gpu --user-data-dir="$(mktemp -d)" --dump-dom http://127.0.0.1:8791/ 2>/dev/null | grep -o '<title>[^<]*</title>'
wait 2>/dev/null
```

Expected output: `<title>cookie=js=visible ls=tok-123</title>` - the server set two cookies and `document.cookie` exposes only the one without `HttpOnly`, while the value in `localStorage` comes straight back out, so an XSS on that origin reads the token even though the session cookie stays out of reach.

A failure looks like `cookie=` empty (the page came from `file://` or a `data:` URL, where cookies belong to an opaque origin and none are sent) or an `Address already in use` traceback from the server, which means another process holds port 8791 - pick a free port or stop the stale listener before rerunning.
