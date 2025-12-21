Ownership and borrowing remove whole classes of memory bug at compile time, so review time goes to logic and to the `unsafe` boundary.

| invocation | what it finds |
|---|---|
| `grep -rn "unsafe" src/` | every `unsafe` block, `unsafe fn`, `unsafe impl` and `#[no_mangle]` export |
| `cargo clippy -- -D clippy::undocumented_unsafe_blocks` | unsafe blocks with no `# Safety` justification |
| `#![forbid(unsafe_code)]` | compile-time refusal in the crate root; dependencies are not covered |
| `cargo geiger --output-format Ascii` | unsafe counts per crate across the dependency tree |
| `cargo tree -d` | duplicate crate versions, where two copies of a type diverge |
| `RUSTFLAGS="-Zsanitizer=address" cargo +nightly test` | memory errors in FFI that the borrow checker cannot see |
| `cargo audit` | advisories matched against the locked set in `Cargo.lock` |

Gotchas: a safe wrapper can still hand out a value built from unchecked bytes, as `str::from_utf8_unchecked` does, so what gets reviewed is the invariant documented at the boundary rather than the keyword.
Macros, generic instantiations and calls into a dependency hide the keyword from a plain `grep` of the call site, so the grep is a starting point and `cargo geiger` is the accounting.
