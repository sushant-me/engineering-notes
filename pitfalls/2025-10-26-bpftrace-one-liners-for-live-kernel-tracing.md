1. Assuming `bpftrace -e` needs no privileges. Attaching kprobes requires root or `CAP_BPF` with `CAP_PERFMON`, and a kernel in lockdown mode may refuse entirely. Symptom: `Permission denied`, or a failure to open `/sys/kernel/btf/vmlinux` on a kernel built without BTF.

2. Using `str()` on a kernel pointer. A kernel `char *` is usually not a NUL-terminated userspace string, and `str()` can fault or read unrelated memory. Symptom: `Invalid argument` from the probe, or a truncated and unreadable string in the output.

3. Filtering in userspace instead of the predicate. Printing every event and piping to `grep` means each one crosses into userspace, and the tracing itself perturbs the workload being measured. Symptom: latency under the probe measurably higher than a run without it.

4. Leaving probes attached. A forgotten kprobe on a hot path runs the script on every call. Symptom: system CPU stays elevated with no output after the terminal closed, and `bpftrace` is still in `ps`.

5. Reading struct fields by hard-coded offset. Offsets differ per kernel version and configuration, so `arg0 + 24` reads the wrong member after an upgrade. Symptom: plausible-looking addresses that survive review until they are cross-checked against the structure definition.
