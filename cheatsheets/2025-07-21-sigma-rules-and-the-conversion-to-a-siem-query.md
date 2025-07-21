Sigma is YAML with a `logsource`, a set of named selections and a condition; conversion maps the generic field names onto one backend's schema.

```yaml
title: Certutil URL cache download
logsource:
  product: windows          # category: process_creation | registry_set | file_event
detection:
  selection:
    Image|endswith: '\certutil.exe'
    CommandLine|contains: 'urlcache'
  condition: selection      # selection and not filter
level: medium               # informational | low | medium | high | critical
status: test                # test | stable | experimental | deprecated
```

- Convert: `sigma convert -t splunk -p splunk_windows rule.yml`, `-t sentinel`, `-t elasticsearch`, `-t qradar`.
- Field modifiers: `|contains`, `|startswith`, `|endswith`, `|re`, `|all`, `|base64offset`, and `|fieldref` for comparing two fields.
- `condition` supports `and`/`or`/`not`, `1 of selection_*`, `all of them`; pipelines (`-p`) rename fields per platform, and a missing pipeline is why a converted query returns nothing.

Gotchas: a `|contains` on a short string converts cleanly and matches far too much — anchor on a full path or add a second selection. And `|base64offset` exists precisely because an encoded payload does not line up with the encoded form of a substring at a fixed offset.
