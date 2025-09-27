**An environment variable is fixed when the process is executed and never moves afterwards, while a file on a mounted volume can be replaced underneath the process — which is why a Secret consumed as env stays stale and one consumed as a file changes in place.**

```bash
python3 - <<'PY'
import os, subprocess, sys, time
open("/tmp/cm-value","w").write("v1\n")
c='import os,time\nfor n in (1,2):\n print("read",n,"env",os.environ["TOKEN"],"file",open("/tmp/cm-value").read().strip(),flush=True)\n time.sleep(1)'
p=subprocess.Popen([sys.executable,"-c",c],env={**os.environ,"TOKEN":"from-env"})
time.sleep(0.5); open("/tmp/cm-value","w").write("v2\n"); p.wait()
PY
```

The output is `read 1 env from-env file v1` then `read 2 env from-env file v2`: the environment never moved while the file did, which is the difference between `envFrom` and a mounted volume in a pod.
Failure looks like `read 2 ... file v1`, which is what a process that read the ConfigMap once at startup shows and is the same staleness deployments hit with env vars, or a changed env value mid-run, which the kernel does not do.
