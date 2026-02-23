**`os.path.exists` answers a question about a path, and `open` acts on whatever that path resolves to at that later moment: against a symlink the check and the use disagree, while `O_NOFOLLOW` refuses the object outright.**

```bash
d=$(mktemp -d); printf 'safe\n' > "$d/real"; ln -s /etc/hostname "$d/link"
python3 - "$d" <<'PY'
import os, sys
p = sys.argv[1] + "/link"
print("check says exists:", os.path.exists(p))
try:
    fd = os.open(p, os.O_RDONLY | os.O_NOFOLLOW); print("read:", os.read(fd, 64)); os.close(fd)
except OSError as e:
    print("O_NOFOLLOW blocked it: errno", e.errno, e.strerror)
fd = os.open(p, os.O_RDONLY); print("plain open read:", os.read(fd, 64).decode().strip()); os.close(fd)
PY
```

Expected output: `check says exists: True`, then `O_NOFOLLOW blocked it: errno 40 Too many levels of symbolic links`, then `plain open read:` followed by the host's hostname - the existence check passed, the descriptor-based open refused to follow the link, and the ordinary `open` read a file nobody validated.

A failure looks like the `O_NOFOLLOW` branch printing `read: b'safe\n'` instead of `ELOOP`, which means the path was already a regular file and the race was never exercised; remember that `O_NOFOLLOW` protects only the final component, so intermediate directories can still be swapped unless you use `openat`/`dir_fd`.
