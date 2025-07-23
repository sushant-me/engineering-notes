Every NTFS MFT record has two timestamp sets, and a mismatch between them is the timestomping signal.

| attribute | offset | updated by |
|---|---|---|
| `$STANDARD_INFORMATION` | 0x10 | the Win32 API — `SetFileTime`, which is what timestomping tools call |
| `$FILE_NAME` | 0x30 | the file system, on create, rename, move or hardlink |

- The test: if SI created < FN created, the file was manipulated, because the file system wrote FN first.
- Precision test: NTFS stores 100 ns ticks; tools commonly write whole seconds, so a creation time ending in `0000000` is suspicious, not proof.
- Parse once: `MFTECmd.exe -f '$MFT' --csv C:\out --csvf mft.csv`, then compare `Created0x10` against `Created0x30` per row.
- Target the diff in a shell: `awk -F, 'NR>1 && $<si> > $<fn> {print}' mft.csv` after locating the two timestamp columns.
- Other sets on the record: `Modified0x10/0x30`, `Accessed0x10/0x30`, `EntryModified0x10/0x30` — check them in pairs too.

Gotchas: rename and move operations legitimately update the FN set, which can reverse the ordering and mask or fake the signal, so correlate with the `$UsnJrnl` or `$LogFile` before concluding. And some filesystems and tools write whole-second timestamps during normal operation.
