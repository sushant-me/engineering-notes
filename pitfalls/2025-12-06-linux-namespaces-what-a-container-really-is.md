1. Treating a container as a virtual machine: it is a process with namespaces and cgroups, so the same process appears with one pid inside the container and another on the host.
   Symptom: a container-side process that cannot be found by the host-side pid, or a kill that works on a pid the container never had.
2. Assuming namespaces isolate the kernel: they do not, and a writable `hostPath`, a `CAP_SYS_ADMIN` container or a kernel bug reaches the host without any namespace escape.
   Symptom: a breakout that needed no sandbox escape at all, only a mount that was already shared.
3. Comparing pids instead of namespace inodes: `/proc/<pid>/ns/pid` reports a per-namespace inode, so two containers whose processes both report pid 1 are different namespaces.
   Symptom: a conclusion that two workloads share a pid namespace because both show pid 1.
4. Forgetting the user namespace: without one the container's uid 0 maps to host root, and `--userns=host` makes a mounted socket or device privilege escalation.
   Symptom: `/proc/self/uid_map` inside the container reads `0 0 4294967295`, an identity map with no translation.
