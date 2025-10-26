**`bpftrace` compiles a small script to eBPF and attaches it to a tracepoint, so events are filtered in the kernel and streamed to your terminal with no module and no recompile.**

```bash
command -v bpftrace >/dev/null && test -r /sys/kernel/btf/vmlinux && echo "bpftrace and BTF present"
bpftrace -e 'tracepoint:syscalls:sys_enter_execve { printf("%-16s %s\n", comm, str(args->filename)); }' &
bp_id=$!; sleep 2; /bin/true; sleep 1; kill -INT "$bp_id"; wait "$bp_id"
```

Expected output: `Attaching 1 probe...` followed by one line per `execve` in that window, including the process this command spawned, printed as `bash             /bin/true`; a probe whose filter never matches prints nothing at all rather than an error.

A failure looks like `ERROR: ... Permission denied` or `Failed to load probe` when you are not root and lack `CAP_BPF`+`CAP_PERFMON`, or `Could not open /sys/kernel/btf/vmlinux` on a kernel built without `CONFIG_DEBUG_INFO_BTF`, in which case struct-field access such as `args->filename` cannot be resolved at all.
