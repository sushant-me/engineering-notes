Falco evaluates YAML rules over a kernel event stream from a modern eBPF probe or a kernel module; container-aware conditions compare container fields against `host`.

```yaml
- rule: Shell spawned in container
  condition: container.id != host and spawned_process and proc.name in (bash, sh, dash)
  output: "shell in container (user=%user.name cmd=%proc.cmdline container=%container.id)"
  priority: NOTICE
```

| piece | values that matter |
|---|---|
| rule skeleton | `rule`, `desc`, `condition`, `output`, `priority`, optional `tags`/`enabled`/`exceptions` |
| condition | `spawned_process`, `container.id != host`, `proc.name in (...)`, `proc.pname`, `fd.name`, `evt.type` |
| output fields | `%user.name`, `%proc.cmdline`, `%container.id`, `%container.image.repository`, `%fd.name` |
| local overrides | `falco_rules.local.yaml`, loaded last so a ruleset update does not overwrite your edits |

```bash
falco -c /etc/falco/falco.yaml -r /etc/falco/falco_rules.local.yaml -M 20   # -M: stop after 20 events
```

Gotcha: `container.id != host` keeps the rule off the node, and dropping it turns every host-side `bash` into an alert; a repeated `rule:` name across files is a fatal load error, not an override.
