Docker's default seccomp profile is an allowlist that denies roughly forty syscalls - including `kexec_load`, the `mount` variants and `ptrace` in some configurations - with `EPERM`; a custom profile replaces that list.

```console
docker run --rm -it --security-opt seccomp=./profile.json \
  --security-opt no-new-privileges --cap-drop ALL myimage:latest
docker inspect --format '{{.HostConfig.SecurityOpt}}' <container>
```

| profile key | meaning |
|---|---|
| `defaultAction: SCMP_ACT_ERRNO` | deny by default - the safe starting point |
| `SCMP_ACT_ALLOW` | per-syscall entries listed under `syscalls[].names` |
| `SCMP_ACT_LOG` | allow but log, where audit support exists; useful while building the list |
| `archMap` | architecture table; a missing `arm64` entry denies on Apple silicon |
| `--security-opt no-new-privileges` | blocks setuid-style transitions out of the sandbox |

Gotchas: a blocked syscall returns `Operation not permitted` rather than crashing, so `seccomp=unconfined` is a diagnostic step and never the fix - trace with `strace -f -e trace=all` and add back only the syscalls seen. Profiles are architecture-specific, so one written for `x86_64` needs its `archMap` extended before `arm64` workloads will run under it.
