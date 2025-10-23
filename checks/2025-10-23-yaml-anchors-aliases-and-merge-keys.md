**An anchor is defined once with `&name`, reused with `*name`, and merged into a mapping with `<<: *name` - a shallow merge that replaces a nested mapping whole.**

```bash
mkdir -p /tmp/y && cat > /tmp/y/a.yaml <<'EOF'
defaults: &d {retries: 3, pool: {max: 5, min: 1}}
svc: {<<: *d, pool: {max: 10}}
EOF
python3 -c "import yaml; print(yaml.safe_load(open('/tmp/y/a.yaml'))['svc'])"
```

The output that confirms it: `{'retries': 3, 'pool': {'max': 10}}` shows `retries` was merged in from the anchor while `pool` was replaced entirely, so `min` no longer exists.

What failure looks like: a downstream default silently disappearing because a deep merge was assumed, or a strict YAML 1.2 parser rejecting `<<` outright rather than merging, since the merge key is a widely supported extension and not core YAML.
