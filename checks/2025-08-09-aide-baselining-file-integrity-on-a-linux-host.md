**A baseline is a hash plus selected metadata, so the useful signal is the split between a content change and an attribute change: `sha256` moving means the bytes moved, a mode bit alone does not.**

```bash
cd /tmp && D=$(mktemp -d) && printf 'config\n' > "$D/app.conf" && chmod 644 "$D/app.conf"
printf '%s  %s\n' "$(sha256sum "$D/app.conf" | cut -d' ' -f1)" "$(stat -c '%n %a %U %s' "$D/app.conf")" > "$D/aide.db"
printf 'evil\n' >> "$D/app.conf"; chmod 600 "$D/app.conf"
printf '%s  %s\n' "$(sha256sum "$D/app.conf" | cut -d' ' -f1)" "$(stat -c '%n %a %U %s' "$D/app.conf")" > "$D/aide.db.new"
diff "$D/aide.db" "$D/aide.db.new" | sed 's/^/changed: /'
echo "the real pair of commands this models: aide --init  ->  mv aide.db.new.gz aide.db.gz  ->  aide --check"
```

The diff shows both lines changing: the leading hash differs, so the content was modified, and the mode in the metadata column went from `644` to `600`. A change confined to the metadata column with an identical hash is an attribute change only — a legitimate `chmod`, or a timestamp if the rule set includes one, which is why the exact expression (`NORMAL = p+i+n+u+g+s+m+c+acl+selinux+xattrs+sha256`) is a tuning decision rather than a default.
Failure looks like a baseline that lives on the same writable filesystem as the data it covers: a root-level attacker rewrites both, and the next `aide --check` reports a clean system. Store `aide.db.gz` off-host or on read-only media.
