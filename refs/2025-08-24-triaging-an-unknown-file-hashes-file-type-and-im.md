- `man 1 file` and the libmagic documentation — how the type is decided from magic bytes rather than from the name.
  Settles what `file -b` is asserting, and how to add a local magic entry for a format it mislabels.
- `man 1 sha256sum` (GNU coreutils) and FIPS 180-4 — the digest definition and the identity it provides.
  Settles that the hash identifies bytes and not a filename, which is why it is the key for lookups and blocking.
- `man 1 strings` (GNU binutils) — `-n` for the minimum length, `-a` to scan every section, plus the encoding options.
  Settles how URLs, mutex names, registry paths and user agents are extracted without executing the sample.
- Microsoft PE Format specification (Microsoft Learn, "PE Format") — the section table and the import and export data directories.
  Settles why an import table holding only `LoadLibrary` and `GetProcAddress` implies packing.
- ssdeep (ssdeep-project) and TLSH (Trend Micro) — context-triggered piecewise and locality-sensitive hashing.
  Settles how a near-identical variant is linked to a known family without a byte-exact match.
