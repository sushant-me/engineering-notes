A container is a set of namespaces plus cgroup limits plus a root filesystem swap: `pid`, `mount`, `net`, `ipc`, `uts`, `user` and `cgroup`.

```bash
unshare --user --map-root-user --pid --fork --mount-proc /bin/bash
ls -l /proc/self/ns/            # one inode per namespace
readlink /proc/1234/ns/net      # net:[4026532284]
nsenter -t 1234 -n ss -tlnp     # run a command in another process's net namespace
```

| namespace | isolates |
|---|---|
| `pid` | process ids and the visible process tree |
| `mnt` | the mount table and the filesystem root |
| `net` | interfaces, routes, sockets and firewall rules |
| `user` | uid and gid mapping, letting a container appear to be root |
| `uts` `ipc` `cgroup` | hostname, SysV/POSIX IPC, and the cgroup view |

- Equal inode numbers under `/proc/<pid>/ns/*` mean the two processes share that namespace, which is the fastest way to tell them apart or together.

Gotcha: inside a user namespace the mapped root has capabilities only within that namespace, so `unshare --user` alone cannot load modules or touch host devices.
