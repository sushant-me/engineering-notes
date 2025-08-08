# Hidden kernel modules: comparing /proc/modules and /sys/module (2025-08-08)

diff <(ls /sys/module) <(cut -d' ' -f1 /proc/modules)
cat /proc/sys/kernel/tainted    # 4096 = out-of-tree, 8192 = unsigned
