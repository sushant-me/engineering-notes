Where this is settled:

- `man 7 pid_namespaces` — settles that a process sees only processes in its own PID namespace, that each namespace has an init process, and that `NSpid` lists the PID as numbered in every ancestor namespace.
- `man 7 namespaces` — settles the namespace list and which clone flag creates each one, including `CLONE_NEWPID`.
- `man 5 proc` — settles `/proc/<pid>/root` and `/proc/<pid>/ns/pid`, the per-process links the detection reads and the reason `/proc/1` inside a shared namespace is not the container entrypoint.
- Docker CLI reference, `docker run --pid` — settles that `--pid=host` places the container in the host PID namespace and `--pid=container:<name>` in another container's.
- Kubernetes API reference, PodSpec `hostPID`, with the "Share Process Namespace between Containers in a Pod" task — settles the pod-level field that does the same thing, and `shareProcessNamespace`, which shares only within the pod rather than with the host.
