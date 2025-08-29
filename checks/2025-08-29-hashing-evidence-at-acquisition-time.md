**A hash taken at acquisition is only meaningful as a pair: the source and the destination image must both produce the same digest, and the comparison has to happen while the source is still attached.**

```bash
head -c 1048576 /dev/urandom > /tmp/src.bin        # stand-in for the source device
dd if=/tmp/src.bin of=/tmp/img.bin bs=1M conv=fsync status=none
sha256sum /tmp/src.bin /tmp/img.bin
cmp /tmp/src.bin /tmp/img.bin && echo "image matches source"
```

The two `sha256sum` lines print the same digest and `cmp` prints `image matches source`, which is the pair that makes the copy defensible; `conv=fsync` is what forces the write to disk before the hash is computed.
Failure looks like one digest for the source and a different one for the image, meaning the copy or the read was truncated, or a matching pair produced without ever hashing the source, which proves only that the copy is internally consistent.
