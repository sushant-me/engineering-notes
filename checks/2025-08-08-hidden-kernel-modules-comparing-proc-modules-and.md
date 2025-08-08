**The kernel module list and the sysfs kobject tree are two views of the same modules, so a module whose sysfs `initstate` is `live` and which has no line in `/proc/modules` means the proc output is being filtered.**

```bash
cd /tmp && live() { for m in $(ls /sys/module); do [ "$(cat /sys/module/$m/initstate 2>/dev/null)" = live ] && echo "$m"; done | sort -u; }
echo "live in sysfs, missing from /proc/modules:"; comm -13 <(cut -d' ' -f1 /proc/modules | sort -u) <(live)
echo "in /proc/modules, not live in sysfs:";       comm -23 <(cut -d' ' -f1 /proc/modules | sort -u) <(live)
echo "tainted: $(cat /proc/sys/kernel/tainted)"
```

The first list is empty on a healthy kernel and the second one is empty too: on this host 208 modules are `live` in sysfs and the same 208 appear in `/proc/modules`. Filtering the `initstate` value matters, because a plain `diff <(ls /sys/module) <(cut -d' ' -f1 /proc/modules)` reports around 200 differences that are all built-in kernel code with no `initstate` file — the naive comparison drowns the signal.
Failure is a non-empty first list, which means something is hiding an entry from the module-list walk. `tainted` checked against bit 12 (4096, out-of-tree) and bit 13 (8192, unsigned) tells you whether the kernel has already lost assurance; a value of `0` with both lists empty is the healthy result.
