Triage order for an unknown sample: identity, then container, then what it imports and what it says.

| step | command | what it gives you |
|---|---|---|
| identity | `sha256sum sample.bin` | the hash lookups, notes and blocks are keyed on |
| container | `file -k sample.bin` | type and architecture from magic bytes; extension ignored |
| fuzzy hash | `ssdeep sample.bin` or `tlsh -f sample.bin` | nearest-neighbour clustering across near-identical variants |
| imports | `objdump -x sample.bin \| grep 'DLL Name'` | a table of only `LoadLibrary`/`GetProcAddress` implies packing |
| strings | `strings -n 8 sample.bin \| sort -u` | URLs, IPs, mutex names, registry paths, user agents |
| build path | `strings sample.bin \| grep -i '\.pdb'` | the linker path, which often names the builder |
| sections | `readelf -S sample.bin` | section names and sizes; odd names or near-raw sections suggest a packer |

Gotchas: `file` and `strings` both work on bytes, so a `.txt` that `file -k` calls `PE32 executable` is a finding, not a parse error. `ssdeep` and `tlsh` scores are not comparable to each other and neither is a percentage, so pick one and keep the whole case on it.
