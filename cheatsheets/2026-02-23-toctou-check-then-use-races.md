A TOCTOU race is any check whose result is stale by the time you act on it: make the check and the use the same syscall on the same object.

| Check | Use instead |
|---|---|
| `os.path.exists(p)` then `open(p)` | `os.open(p, os.O_RDONLY \| os.O_NOFOLLOW)` then `os.fstat(fd)` |
| `access(2)` then `open(2)` | open and inspect the descriptor; `access` reflects the real UID |
| Create only if absent | `os.open(p, os.O_CREAT \| os.O_EXCL \| os.O_WRONLY, 0o600)` |
| Directory-relative access | `os.open(dir)` then `os.open(name, dir_fd=fd)`, `os.stat(..., dir_fd=fd, follow_symlinks=False)` |
| Move or delete | `os.rename(src, dst, src_dir_fd=..., dst_dir_fd=...)`, `os.unlink(name, dir_fd=fd)` |
| Shell scripts | `[ -L f ]` and `test -O` are racy; use them for reporting only |
| Balance then debit | one statement: `UPDATE acct SET bal = bal - :amt WHERE id = :id AND bal >= :amt` |
| Read a file you validated | `os.fstat(fd)` and compare `st_dev`/`st_ino` with the object you checked |
| Temporary files | `tempfile.mkstemp` / `NamedTemporaryFile` (O_EXCL, mode 0600) |

- `O_NOFOLLOW` protects only the final path component: an intermediate directory can still be replaced, which is what `openat`/`dir_fd` exists for, and `lstat` checks remain racy no matter how they are written.
- Never retry a whole check-then-use sequence; retry only the atomic operation, and treat "the object changed under me" (`ESTALE`, `ENOENT`, `ELOOP`) as a real result rather than a transient error to loop over.
