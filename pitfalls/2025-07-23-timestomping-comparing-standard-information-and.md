1. Comparing `$STANDARD_INFORMATION` with itself. Reading only the offset 0x10 set shows the manipulated values as internally consistent, because `SetFileTime` writes exactly that set; the tell is the offset 0x30 copy, not a second SI reading.

2. Expecting `$FILE_NAME` to update on every write. It is rewritten by the file system on metadata changes such as create, rename and move, so a large SI-to-FN gap is weak evidence alone and needs the USN journal to support it.

3. Comparing only creation times. Each set holds four timestamps, and a manipulated modification time is missed by a creation-only comparison; read the pair as a whole and check the resulting ordering for contradictions.

4. Missing sub-second granularity. NTFS stores 100-nanosecond ticks, so a timestamp landing exactly on a whole second, or on zero, is a tool signature rather than a file system one, and truncating the column to seconds hides it.

5. Parsing the live `$MFT` only. The `$MFTMirr` copy holds the first records and can disagree with the primary after a manipulation; read both and record which one the finding came from.
