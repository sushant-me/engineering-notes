**A container that shares the host PID namespace shows the host init as `/proc/1`, and the same namespace exposes `/proc/<hostpid>/root`, so the flag is an escape primitive rather than an information leak.**

```bash
echo "PID 1: $(cat /proc/1/comm 2>/dev/null)"; echo "visible PIDs: $(ls /proc | grep -c '^[0-9]')"
echo "container ns: $(readlink /proc/1/ns/pid 2>/dev/null)"; echo "self:  $(readlink /proc/self/ns/pid 2>/dev/null)"
[ -r /proc/1/root/etc/hostname ] && echo "escape check: /proc/1/root/etc/hostname readable -> observing host filesystem" || echo "escape check: /proc/1/root not available to this uid"
```

In an isolated container `/proc/1/comm` is the entrypoint process (`nginx`, `node`, `python3`) and the PID count is single or double digits. With `--pid=host` it is `systemd` (or `init`) for a workload whose entrypoint is a web server, the PID count is in the hundreds and matches the node, and `readlink` on both namespaces returns the same inode number — identical inodes mean no isolation at all.
Failure looks like reading `/proc/1/comm` in a namespace shared only among containers in the same pod (it shows the sandbox process, not `systemd`), or `/proc/1/root` returning `Permission denied` because the reader is not root — the namespace is still shared, so the correct conclusion is "escape possible for a root process in this container", not "isolated".
