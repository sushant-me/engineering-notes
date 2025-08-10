**The rule is only container-aware because of `container.id != host`; drop that clause and the operator's own shell on the node matches the same condition.**

```bash
cd /tmp && cat > falco.json <<'EOF'
{"rule":"Shell spawned in container","priority":"Notice","output_fields":{"container.id":"3f2a1b9c0d4e","proc.name":"bash","proc.cmdline":"bash -i","user.name":"root"}}
{"rule":"Shell spawned in container","priority":"Notice","output_fields":{"container.id":"host","proc.name":"bash","proc.cmdline":"bash","user.name":"ops"}}
EOF
jq -r 'select(.rule=="Shell spawned in container") | [.output_fields["container.id"], .output_fields["proc.cmdline"], .output_fields["user.name"]] | @tsv' falco.json
jq -r '[.output_fields["container.id"] != "host"] | @tsv' falco.json | sort | uniq -c
```

Both records carry the same `proc.name`, so the process condition alone cannot separate them: the first row is `3f2a1b9c0d4e bash -i root` (a shell inside a workload) and the second is `host bash ops` (a legitimate session on the node). The container clause is what makes the rule usable, and `container.id` is a truncated hex id that needs a join against the runtime to become an image or pod name.
Failure looks like an alert stream in which the `host` container id is the most frequent value — that is the rule firing on administration rather than on intrusion — or a shell you know you opened inside a container producing no alert, which means Falco's probe attached after the process started or the event lacked container context.
