`/proc/modules` and `/sys/module` are two views of the loaded-module list produced by different kernel code paths, so a module visible in sysfs and absent from proc is the mismatch worth chasing - and the reverse direction is normal.

```bash
comm -13 <(cut -d' ' -f1 /proc/modules | sort) <(ls /sys/module | sort)   # in sysfs, not in proc
lsmod | wc -l; ls /sys/module | wc -l
python3 -c 't=int(open("/proc/sys/kernel/tainted").read()); print("out-of-tree",t>>12&1,"unsigned",t>>13&1)'
```

| taint bit | value | meaning |
|---|---|---|
| 12 | 4096 | an out-of-tree module is loaded |
| 13 | 8192 | an unsigned module is loaded |

Gotchas: built-in drivers have `/sys/module` entries with no `/proc/modules` line, so only the sysfs-only direction indicates filtering; and `/proc/sys/kernel/tainted` is a bitmask, so read the bits rather than comparing the decimal - `4096` and `8192` set together read as `12288`.
