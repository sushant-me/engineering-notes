Asserts that a file's type is decided by its magic bytes rather than its extension, and that the SHA-256 digest follows the content and not the name.

```bash
set -eu
d=$(mktemp -d); trap 'rm -rf "$d"' EXIT
printf '\x7fELF\x02\x01\x01\x00' > "$d/sample.jpg"      # the extension lies
file -b "$d/sample.jpg" | grep -q '^ELF' || { echo "FAIL: file(1) ignored the magic bytes"; exit 1; }
cp "$d/sample.jpg" "$d/renamed.png"
a=$(sha256sum < "$d/sample.jpg" | cut -d' ' -f1)
b=$(sha256sum < "$d/renamed.png"  | cut -d' ' -f1)
[ "$a" = "$b" ] || { echo "FAIL: digest changed with the filename"; exit 1; }
grep -qa 'ELF' "$d/sample.jpg" || { echo "FAIL: strings found no marker"; exit 1; }
echo "OK: type from magic, digest from content ($a)"
```

Needs a POSIX shell with GNU coreutils (`sha256sum`, `grep -a`) and `file` built with libmagic; it writes only under `mktemp -d` and uses no network.
