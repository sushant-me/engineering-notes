# bpftrace one-liners for live kernel tracing (2025-10-26)

# every exec, with the calling process
bpftrace -e 'tracepoint:syscalls:sys_enter_execve {
    printf("%-16s %s\n", comm, str(args->filename)); }'

# TCP connect attempts with destination
bpftrace -e 'kprobe:tcp_connect {
    printf("%s -> %s:%d\n", comm, ntop(((struct sock *)arg0)->__sk_common.skc_daddr), 0); }'
