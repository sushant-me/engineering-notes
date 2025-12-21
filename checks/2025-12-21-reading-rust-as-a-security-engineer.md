**The review surface of a Rust crate is the `unsafe` blocks and the FFI declarations, and a `# Safety` section that is missing is the finding: the precondition exists whether or not it is written down.**

```bash
mkdir -p /tmp/rustchk && cat > /tmp/rustchk/lib.rs <<'EOF'
pub fn checksum(a: u8, b: u8) -> u8 { a.wrapping_add(b) }
pub unsafe fn from_raw_parts(ptr: *const u8, len: usize) -> &'static [u8] {
    std::slice::from_raw_parts(ptr, len) }
unsafe extern "C" { fn strlen(s: *const u8) -> usize; }
EOF
grep -nE '\bunsafe\b|extern "C"' /tmp/rustchk/lib.rs; echo "Safety docs: $(grep -c '# Safety' /tmp/rustchk/lib.rs)"
```
The grep prints the `pub unsafe fn` and `unsafe extern "C"` lines — the only lines a memory-safety review has to read in full — and the count prints `Safety docs: 0`, so the contract on `ptr` and `len` is unstated and each caller has to be checked instead.
Failure looks like `grep -rn 'unsafe' src/` returning nothing on a crate that calls into C, which means the search missed a generated binding or a vendored module and the FFI boundary went unreviewed; the deeper failure is an `unsafe fn` whose callers cannot satisfy an undocumented invariant.
