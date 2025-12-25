**An idempotent task converges: the same playbook reports one changed task on the first run and zero on the second, because the module compares the declared state with the state on the host before acting.**

```bash
d=$(mktemp -d); cat > "$d/p.yml" <<'YML'
- hosts: localhost
  gather_facts: false
  tasks:
    - ansible.builtin.file: {path: "{{ d }}/marker", state: directory}
YML
for i in 1 2; do printf 'run %s changed tasks: ' "$i"; ansible-playbook -i localhost, -c local "$d/p.yml" | grep -c '^changed: \[localhost\]'; done
```

Expected output: `run 1 changed tasks: 1` and `run 2 changed tasks: 0` - the `file` module reports a change only when it had to create the directory, so a rerun converges instead of re-applying.

A failure looks like `run 2 changed tasks: 1`: replace the module with `ansible.builtin.command: mkdir -p "{{ d }}/marker"` and it reports changed on every run, because a `command`/`shell` task has no notion of desired state - add `creates: "{{ d }}/marker"`, `removes:`, or an explicit `changed_when:` to make it converge.
