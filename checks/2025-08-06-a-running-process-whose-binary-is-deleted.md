**Unlinking an executable does not stop the process: `/proc/<pid>/exe` still points at the unlinked inode, and copying through that link returns the exact image that is running.**

```bash
cp /bin/sleep /tmp/gone && /tmp/gone 300 & sleep 1
pid=$(pgrep -f '^/tmp/gone' | head -1)
rm -f /tmp/gone
ls -l /proc/$pid/exe
cp /proc/$pid/exe /tmp/recovered.bin && sha256sum /tmp/recovered.bin /bin/sleep
kill $pid
```

`ls -l` prints `/proc/<pid>/exe -> /tmp/gone (deleted)` and the two sha256 values match, because the inode survives the unlink for as long as a process maps it.
Failure looks like `No such file or directory` from the copy, which means the process had already exited and the inode went with it, or a digest that differs from the packaged binary, which points at a replaced executable rather than an ordinary rename.
