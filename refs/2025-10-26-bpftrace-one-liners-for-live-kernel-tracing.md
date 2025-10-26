Where this is settled: the probe types and script syntax, the kernel features bpftrace requires, and what an eBPF program is allowed to do.

- bpftrace documentation, *Probe types* and *Language* (official project docs) — `tracepoint:`, `kprobe:` and `uprobe:` prefixes, filters in C-like predicates, and the built-in `comm`, `pid` and `args`.
- man 8 bpftrace — the command-line surface: `-l` to list probes, `-e` for an inline program, `--info` for kernel feature detection.
- Linux kernel documentation, `Documentation/bpf/btf.rst` — BTF, what `/sys/kernel/btf/vmlinux` contains, and why typed access to kernel structs depends on it.
- Linux kernel documentation, `Documentation/bpf/verifier.rst` — the verifier that rejects an unsafe program before it runs, which is why a tracing script cannot loop or dereference freely.
- Cilium, *BPF and XDP Reference Guide* — the program types and attach points underneath the bpftrace syntax.
