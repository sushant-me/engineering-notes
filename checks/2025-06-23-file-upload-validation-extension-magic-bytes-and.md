**Magic bytes identify a container, not the content: a file can satisfy an image check in its leading bytes and still carry an executable payload in its tail.**
```bash
python3 - <<'PY'
import subprocess
p = "/tmp/upload-demo.gif"
open(p, "wb").write(b"GIF89a" + b"\x00"*32 + b"<?php system($_GET['c']); ?>")
print("file(1):", subprocess.run(["file","-b",p], capture_output=True, text=True).stdout.strip())
print("tail   :", open(p,"rb").read()[-28:])
PY
```

`file -b` prints `GIF image data, version 89a` - a valid image by both name and magic - yet the tail reads back as the PHP payload, so a validator that stops at either accepts it.
Failure looks like a check that passes on this file and then stores it under the client-supplied name in a web-served directory.
