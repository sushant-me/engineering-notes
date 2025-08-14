# Detecting a container that can see the host PID namespace (2025-08-14)

cat /proc/1/comm                # host init name in a container => --pid=host
ls /proc | grep -c '^[0-9]'     # a container normally sees only its own PIDs
readlink /proc/1/ns/pid
