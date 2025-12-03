**The default seccomp profile installs a filter into every container, which the kernel reports as `Seccomp: 2` in `/proc/self/status`; `--security-opt seccomp=unconfined` reports `Seccomp: 0` instead.**

```bash
docker run --pull=never --rm alpine:latest grep -E '^Seccomp' /proc/self/status
docker run --pull=never --rm --security-opt seccomp=unconfined alpine:latest grep -E '^Seccomp' /proc/self/status
docker run --pull=never --rm --cap-drop ALL --security-opt no-new-privileges alpine:latest grep -E '^NoNewPrivs' /proc/self/status
```

The first prints `Seccomp: 2` with `Seccomp_filters: 1`, the second prints `Seccomp: 0` with `Seccomp_filters: 0`, and the third prints `NoNewPrivs: 1`; `--pull=never` keeps the check on the image already in `docker images`, with no registry call.
Failure looks like `Seccomp: 0` on the first command, which means the daemon is running with seccomp disabled or the container was started `--privileged`, or `Seccomp: 2` under `seccomp=unconfined`, which means a different profile is pinned daemon-wide.
