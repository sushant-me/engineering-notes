`bpftrace` compiles a small script to eBPF and attaches it to a kprobe, tracepoint or uprobe - no kernel module, no recompile, output streamed to your terminal.

| Task | Invocation |
|---|---|
| List matching probes | `bpftrace -l 'tracepoint:syscalls:*'`, `bpftrace -l 'kprobe:tcp*'` |
| Every exec with its caller | `bpftrace -e 'tracepoint:syscalls:sys_enter_execve { printf("%s %s\n", comm, str(args->filename)); }'` |
| Count connections per process | `bpftrace -e 'kprobe:tcp_connect { @[comm] = count(); } interval:s:10 { exit(); }'` |
| Filter in the kernel | `... /comm == "nginx"/ { @[str(args->filename)] = count(); }` |
| Sampling profiler | `bpftrace -e 'profile:hz:99 { @[kstack] = count(); }'` |
| Userspace function | `bpftrace -e 'uprobe:/usr/bin/bash:readline { printf("%s\n", str(arg0)); }'` |
| Run a saved script | `bpftrace file.bt` |
| Trace one command only | `bpftrace -c ./prog -e '...'` |
| Debug the script | `bpftrace -d -e '...'` (dump the generated BPF) |

- Access needs root or `CAP_BPF`+`CAP_PERFMON` plus a kernel with BTF (`/sys/kernel/btf/vmlinux`); without BTF, struct-field access like `args->filename` fails to compile, and a probe that never fires prints nothing rather than an error.
- `@` maps are printed when the script exits, so add `interval:s:N { exit(); }` for unattended runs; also prefer tracepoints over kprobes, because kprobe names track kernel function symbols and change between kernel versions while tracepoints are a stable ABI.
