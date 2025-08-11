**The runtime flags that narrow the attack surface are only real if they appear in the container's `HostConfig`; a `docker run` line in a deployment file proves nothing about the container that is running.**

```bash
cd /tmp && cat > inspect.json <<'EOF'
[{"HostConfig":{"ReadonlyRootfs":true,"CapDrop":["ALL"],"SecurityOpt":["no-new-privileges"],"Tmpfs":{"/tmp":"rw,noexec,nosuid"}},"Config":{"User":"1000:1000"}}]
EOF
jq -r '.[0] | [.HostConfig.ReadonlyRootfs, (.HostConfig.CapDrop|join(",")), (.HostConfig.SecurityOpt|join(",")), .Config.User, .HostConfig.Tmpfs["/tmp"]] | @tsv' inspect.json
```
The line printed is `true	ALL	no-new-privileges	1000:1000	rw,noexec,nosuid`; the same five values come back from a live container as `docker inspect --format '{{.HostConfig.ReadonlyRootfs}} {{.HostConfig.CapDrop}} {{.HostConfig.SecurityOpt}} {{.Config.User}}' <name>`.
Failure looks like `false`, `null`, `[]` or `0` in any of those columns — an empty `CapDrop` is the full default capability set, and a `User` of `0` or empty means the workload still lands on the host as root after a breakout.
