1. **Assuming a separate root filesystem means a separate PID namespace.** `--pid=host`, or `hostPID: true` in a pod spec, shares the host namespace, so `/proc/1` is the host init.
   Symptom: `ps` inside the container lists processes the image never started.
2. **Checking only the pod spec.** The same effect arrives through a privileged container that joins the namespace at runtime, or through a sidecar, while the application container's own spec looks clean.
   Symptom: `/proc/1/comm` reads `systemd` on a workload whose spec contains no `hostPID`.
3. **Signalling by process name.** `pkill` or `killall` from inside the container reaches host processes that share the same `comm`.
   Symptom: an unrelated service on the node restarts whenever a container script cleans up what it believes are its own workers.
4. **Reading `/proc/1/ns/pid` from the wrong process.** The link is per-process, so comparing the application container against a tool running in a privileged sidecar compares two different things.
   Symptom: the inode matches the node and the check "proves" there is no isolation when only the sidecar was shared.
5. **Treating it as information disclosure only.** For a root process, `/proc/<hostpid>/root` resolves to the host filesystem, so the flag is a read and write primitive rather than a view.
   Symptom: the container reads or modifies node files under `/proc/1/root/etc/`, including files no volume mounted.
