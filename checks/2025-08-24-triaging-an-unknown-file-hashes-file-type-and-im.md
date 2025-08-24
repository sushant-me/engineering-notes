**`file` reads the magic bytes of a container, not its name, so the extension mismatch that makes a sample interesting shows up before anything is executed.**

```bash
cp /bin/ls /tmp/sample.jpg
sha256sum /tmp/sample.jpg | cut -c1-32
file /tmp/sample.jpg
strings -n 8 /tmp/sample.jpg | sort -u | head -5
```

`file` prints `ELF 64-bit LSB pie executable, x86-64 ... stripped` for a file named `.jpg`, and the SHA-256 prefix is the identity to record and look up; the `strings` output is library and format text, which is read *instead of* running the sample.

A failure is `file` printing `JPEG image data` or `empty`: either the copy was truncated or the sample genuinely is what the extension claims, and there is no mislabelled container to triage.
