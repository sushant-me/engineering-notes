# Linux namespaces: what a container really is (2025-12-06)

unshare --user --map-root-user --mount --pid --fork /bin/bash
ls -l /proc/self/ns/            # one inode per namespace
nsenter -t 1234 -n ss -tlnp     # enter another process's net namespace
