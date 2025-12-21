# Reading Rust as a security engineer (2025-12-21)

// the unsafe block must state and uphold an invariant
/// # Safety
/// `ptr` must be valid for `len` bytes and aligned.
pub unsafe fn from_raw_parts(ptr: *const u8, len: usize) -> &'static [u8] {
    std::slice::from_raw_parts(ptr, len)
}
