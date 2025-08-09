AIDE hashes the attributes named in a rule expression, stores the result as a baseline database, and later reports every entry that changed against it.

```bash
aide --init                                  # build the baseline (aide.db.new.gz)
mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
aide --check                                 # added / removed / changed vs baseline
aide --update                                # check, then write a new candidate baseline
aide --config=/etc/aide.conf --init          # an alternate rule set
```

| attribute | meaning |
|---|---|
| `p` `i` `n` `u` `g` | permissions, inode, link count, uid, gid |
| `s` `m` `c` `b` | size, mtime, ctime, block count |
| `sha256` / `sha512` | content digest |
| `acl` `selinux` `xattrs` | extended metadata |

- Define groups and apply them per tree: `NORMAL = p+i+n+u+g+s+m+c+sha256`, then `!/var/log` and `!/proc` to exclude a subtree.

Gotcha: including `m` and `c` reports every legitimate `touch` as a change, and a baseline stored on the same writable filesystem lets root rewrite the reference the next check trusts.
