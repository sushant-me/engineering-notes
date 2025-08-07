**`/etc/ld.so.preload` applies one shared object to every dynamically linked program started afterwards, and the hook is visible as soon as the object interposes a libc symbol.**

```bash
cd /tmp && printf '%s\n' '#include <unistd.h>' '#include <sys/syscall.h>' 'ssize_t write(int fd, const void *b, size_t n){' '  static const char p[]="[ld-preload-hook] ";' '  if (fd==1){ long r=syscall(SYS_write,2,p,sizeof(p)-1); (void)r; }' '  return (ssize_t)syscall(SYS_write, fd, b, n);' '}' > hook.c
gcc -shared -fPIC -o hook.so hook.c && LD_PRELOAD=/tmp/hook.so cat /etc/hostname 2>/tmp/hook.err
echo "trace: $(cat /tmp/hook.err)"
cat /etc/ld.so.preload 2>/dev/null | sed 's/^/preload entry: /' || echo "no /etc/ld.so.preload (the normal state)"
```

The `cat` still prints the hostname, and `trace:` prints `[ld-preload-hook]` — evidence that the library listed in `LD_PRELOAD` was mapped into `cat` before libc and its `write` was the one called. The hook has to reach the kernel through `syscall(SYS_write, ...)`, because calling `write` from inside the hook re-enters the hook. On a normal host `cat /etc/ld.so.preload` fails or prints nothing; any non-empty line names a `.so` that every program loads, so verify that path by package (`dpkg -S <path>`) and by hash.
Failure looks like no `trace:` line at all, which means the object was not loaded — a setuid binary strips `LD_PRELOAD`, and a statically linked tool was never subject to the linker. A missing `/etc/ld.so.preload` is not a finding.
