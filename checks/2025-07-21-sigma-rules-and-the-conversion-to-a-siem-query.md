**A Sigma rule is portable only if the two fields it names resolve in the target schema after the pipeline runs; a conversion that drops a modifier silently widens the match.**

```bash
mkdir -p /tmp/sigma-demo && cd /tmp/sigma-demo && cat > certutil_download.yml <<'EOF'
title: Certutil URL cache download
logsource: {product: windows, category: process_creation}
detection:
  selection:
    Image|endswith: '\certutil.exe'
    CommandLine|contains: 'urlcache'
  condition: selection
level: medium
EOF
pipx run sigma-cli convert -t splunk -p splunk_windows certutil_download.yml 2>/dev/null || \
  python3 -c "import yaml,sys; r=yaml.safe_load(open('certutil_download.yml')); print('selection keys:', list(r['detection']['selection'])); print('condition:', r['detection']['condition'])"
```

The conversion emits one SPL line containing `Image="*\\certutil.exe"` and `CommandLine="*urlcache*"` joined by `AND`, which preserves both the anchored end and the substring match. The parser fallback, if `sigma-cli` is unavailable, still shows the two modified keys and the condition they feed.
Failure looks like a query with a bare `certutil.exe` (the `|endswith` was dropped, so any binary named certutil matches anywhere) or with the two selections joined by `OR`, which inverts the rule's intent.
