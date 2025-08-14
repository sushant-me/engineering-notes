A container with `--pid=host` (or `hostPID: true`) shares the host PID namespace, so `/proc/1` is host init and `/proc/<hostpid>/root` reaches the host filesystem for a root process.

| check | isolated container | shared namespace |
|---|---|---|
| `cat /proc/1/comm` | the workload entrypoint (`nginx`, `node`, `python3`) | `systemd` or `init` |
| `ls /proc \| grep -c '^[0-9]'` | single or double digits | hundreds, matching the node |
| `readlink /proc/1/ns/pid` | differs from the node's inode | identical to the node's inode |
| `[ -r /proc/1/root/etc/hostname ]` | not readable | readable as root |
| `/proc/self/status` `NSpid:` | one value | two values, container pid then host pid |

```bash
echo "init: $(cat /proc/1/comm)  visible: $(ls /proc | grep -c '^[0-9]')"
echo "ns: $(readlink /proc/1/ns/pid) self: $(readlink /proc/self/ns/pid)"
grep -E '^(NSpid|CapEff):' /proc/self/status
docker inspect --format '{{.HostConfig.PidMode}}' <container>     # "host" confirms the flag from outside
kubectl get pod <pod> -o jsonpath='{.spec.hostPID}{"\n"}'          # "true" confirms it from the spec
```

Gotchas: `NSpid:` with two entries also appears for any process in a normal container (the container namespace is still nested inside the host), so it indicates nesting, not sharing — compare inode numbers instead. And a shared namespace is only an escape when the process has the capability to read `/proc/<hostpid>/root`, so record the capability set alongside the flag.
