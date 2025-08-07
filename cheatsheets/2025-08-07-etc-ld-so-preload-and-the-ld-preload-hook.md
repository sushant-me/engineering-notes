`/etc/ld.so.preload` holds one absolute path per line; every object listed is mapped into any dynamically linked program before libc, which is what makes a single line a host-wide hook.

| item | detail |
|---|---|
| file | `/etc/ld.so.preload`, applied by `ld.so(8)` to every dynamically linked binary |
| precedence | a preloaded object is searched first, so `readdir`, `open`, `read`, `unlink` can be interposed |
| inspect | `cat /etc/ld.so.preload`; `ldd /bin/ls` shows the object under its full path |
| attribution | `sha256sum <object>`, then `dpkg -S <object>` or `rpm -qf <object>` to see whether any package owns it |
| per process only | `LD_PRELOAD=/tmp/x.so cmd` affects one process; the file affects the whole host |
| ignores it | setuid and setgid binaries ignore `LD_PRELOAD`, so only the host-wide file covers `sudo` |
| static tools | `busybox ls`, a Go binary or a static `find` is not linked through it and still sees the truth |
| removal | blank the file first, then remove the object; `ldconfig` does not manage this list |

Gotchas: an entry naming a missing file makes the linker print `ERROR: ld.so: object '...' cannot be preloaded` before every dynamically linked command, while a working hook is silent. `ldd` runs the loader on the binary, so never point it at an untrusted file - use `objdump -p` or `readelf -d` to read the `NEEDED` list instead.
