Idempotence is the second run reporting `ok` rather than `changed`: module tasks converge, while `command` and `shell` do not unless they are told when they have work to do.

| idiom | use |
|---|---|
| `creates:` / `removes:` | run a `command` only when a path is absent / present |
| `changed_when:` | replace the module's change detection |
| `failed_when:` | replace the module's failure detection |
| `no_log: true` | keep a secret out of the log and out of `-v` output |
| `check_mode: false` | run a task even under `--check` |
| `notify:` with `handlers:` | restart once, at the end, only if something changed |

```bash
ansible-playbook site.yml --check --diff   # show drift without changing anything
ansible-playbook site.yml --diff           # the second real run should report changed=0
```

Gotcha: `state: latest` and a bare `command` report `changed` on every run, so the recap stops meaning anything and genuine drift hides in the noise.
