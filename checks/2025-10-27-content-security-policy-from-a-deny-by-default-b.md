**CSP is deny-by-default: with `default-src 'none'` an inline `<script>` in the same document does not execute, while the identical page without the policy runs it.**

```bash
d=$(mktemp -d)
printf '<title>t</title><script>document.title="ran"</script>' > "$d/off.html"
printf '<meta http-equiv="Content-Security-Policy" content="default-src %s"><title>t</title><script>document.title="ran"</script>' "'none'" > "$d/on.html"
for f in off on; do printf '%s: ' "$f"; timeout 40 chromium --headless --disable-gpu --user-data-dir="$d/prof" --dump-dom "file://$d/$f.html" 2>/dev/null | grep -o '<title>[^<]*</title>'; done
```

Expected output: `off: <title>ran</title>` and `on: <title>t</title>` - the title is set by the inline script only on the page with no policy, because with no `script-src` directive the browser falls back to `default-src 'none'` and blocks the script before it runs.

A failure looks like `on: <title>ran</title>` (the meta policy was malformed or applied after the script, or the browser came from a version that ignores meta CSP) or two empty results plus a sandbox/display error, in which case run `chromium --version` and make sure the profile directory is writable by the user running the command.
