**A minimized input is only valid if it reproduces the *same* fault: the byte count must fall while the signal stays identical, because a smaller file that crashes differently has replaced the bug rather than isolated it.**

```python
python3 - <<'PY'
import os, subprocess
os.makedirs("/tmp/tmin", exist_ok=True)
open("/tmp/tmin/orig","wb").write(b"A"*2000 + b"FUZZ" + b"B"*2000)
open("/tmp/tmin/min","wb").write(b"FUZZ")
t = "/tmp/tmin/t.sh"
open(t,"w").write('#!/bin/sh\ngrep -q FUZZ "$1" && kill -SEGV $$\n'); os.chmod(t, 0o755)
for f in ("orig", "min"):
    r = subprocess.run([t, f"/tmp/tmin/{f}"])
    print(f, os.path.getsize(f"/tmp/tmin/{f}"), "rc", r.returncode)
PY
```
Both rows print `rc -11` while the sizes differ (4004 against 4), which is the property `afl-tmin -i crashes/id:000000 -o crash.min -- ./parse_fuzz @@` must preserve: the minimized file still faults inside the same frame, verified by re-running the target and comparing the sanitizer message, not merely a non-zero exit.
Failure looks like the minimized row printing `rc 0` (the fault no longer reproduces) or a different positive return code, which means the minimizer traded the crash for an ordinary error path and the original root cause was never reached.
