**Asserts that this kernel resolves the two probes the note uses, `tracepoint:syscalls:sys_enter_execve` and `kprobe:tcp_connect`, and that BTF is present for typed argument access.**

```bash
set -u
fail() { echo "FAIL: $*"; exit 1; }
command -v bpftrace >/dev/null || fail "bpftrace is not installed"
[ -r /sys/kernel/btf/vmlinux ] || fail "no BTF at /sys/kernel/btf/vmlinux"
bpftrace -l 'tracepoint:syscalls:sys_enter_execve' | grep -q sys_enter_execve \
  || fail "tracepoint:syscalls:sys_enter_execve does not resolve"
bpftrace -l 'kprobe:tcp_connect' | grep -q tcp_connect \
  || fail "kprobe:tcp_connect does not resolve"
echo "ok: both probes resolve and BTF is readable"
```

Environment: Linux with bpftrace installed and a kernel built with `CONFIG_DEBUG_INFO_BTF`; listing probes needs no privileges, while attaching one needs root or `CAP_BPF` together with `CAP_PERFMON`.
