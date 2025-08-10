Asserts that a Falco rules file defining the container-shell rule passes validation and keeps both the host exclusion and the spawned_process gate.

```bash
cat > /tmp/shell_rule.yaml <<'EOF'
- rule: Shell spawned in container
  desc: interactive shell inside a container
  condition: container.id != host and spawned_process and proc.name in (bash, sh, dash)
  output: "shell in container (user=%user.name cmd=%proc.cmdline container=%container.id)"
  priority: NOTICE
EOF
falco --validate /tmp/shell_rule.yaml || { echo "FAIL: rule did not validate"; exit 1; }
grep -q 'container.id != host' /tmp/shell_rule.yaml && grep -q spawned_process /tmp/shell_rule.yaml \
  || { echo "FAIL: host exclusion or spawned_process gate missing"; exit 1; }
```

Needs Falco 0.34 or later on a Linux host with a modern eBPF or kernel-module probe available; validation reads the file only and needs no live events.
