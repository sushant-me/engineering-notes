**A user namespace plus a PID namespace is enough to make an ordinary process see itself as root and as PID 1, with no privilege on the host and nothing written outside /tmp.**

```bash
echo "host:  uid=$(id -u) pid_ns=$(readlink /proc/self/ns/pid)"
unshare --user --map-root-user --pid --fork sh -c 'echo "inner: uid=$(id -u) pid=$$ pid_ns=$(readlink /proc/self/ns/pid)"'
```

Expected output: a `host:` line with your real UID and the host `pid:[...]` inode, then an `inner:` line with `uid=0`, `pid=1` and a different `pid:[...]` inode - `--map-root-user` maps the caller to root only inside the new user namespace, and `--fork` makes the child the init process of the new PID namespace, so it is PID 1 there and invisible to the host's PID numbering.

A failure looks like `unshare: unshare failed: Operation not permitted`: unprivileged user namespaces are disabled (`sysctl kernel.unprivileged_userns_clone` is 0, or `user.max_user_namespaces` is 0), or a container runtime/seccomp profile blocks `CLONE_NEWUSER`. If the inner UID prints as 1000 instead of 0, `--map-root-user` was omitted and only the namespaces were created.
