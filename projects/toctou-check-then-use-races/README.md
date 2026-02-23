# toctou-probe

Audits the paths a privileged process is about to open: is each one a symlink, what does
`os.path.exists` claim about it, and does the descriptor-based open with `O_NOFOLLOW` accept it? A path
that exists but is refused by `O_NOFOLLOW` is the shape of a check-then-use bug.

How to run it:

```bash
cat > /tmp/toctou-probe.py <<'PY'
#!/usr/bin/env python3
import os, stat, sys
if sys.argv[1:2] in (["-h"], ["--help"]): print("usage: toctou-probe.py PATH [PATH ...]"); sys.exit(0)
if len(sys.argv) < 2: sys.exit("usage: toctou-probe.py PATH [PATH ...]")
for p in sys.argv[1:]:
    try: st = os.lstat(p)
    except OSError as e: print("%s: cannot stat (%s)" % (p, e.strerror)); continue
    kind = "symlink" if stat.S_ISLNK(st.st_mode) else "regular"
    try:
        os.close(os.open(p, os.O_RDONLY | os.O_NOFOLLOW)); verdict = "safe: O_NOFOLLOW accepted it"
    except OSError as e:
        verdict = "UNSAFE: O_NOFOLLOW refused it (%s), a plain open() would follow" % e.strerror
    print("%s: %s, exists()=%s, resolves to %s -> %s" % (p, kind, os.path.exists(p), os.path.realpath(p), verdict))
PY
python3 /tmp/toctou-probe.py /srv/app/upload /srv/app/upload/latest
```

A worked example, with `latest` a symlink pointing outside the upload directory:

```console
$ ln -s /etc/hostname /tmp/upload/latest
$ python3 /tmp/toctou-probe.py /tmp/upload/latest
/tmp/upload/latest: symlink, exists()=True, resolves to /etc/hostname -> UNSAFE: O_NOFOLLOW refused it (Too many levels of symbolic links), a plain open() would follow
```

An existence check on that path returns true, so code guarded by `os.path.exists` proceeds and reads
`/etc/hostname`; the same decision made with `os.open(..., O_NOFOLLOW)` plus `os.fstat(fd)` fails closed.

Limits: it observes one moment and only the final path component, so it cannot prove a race absent;
an intermediate directory can still be swapped (`openat` with a directory descriptor is the fix), and
it says nothing about who may write to the directories involved.
