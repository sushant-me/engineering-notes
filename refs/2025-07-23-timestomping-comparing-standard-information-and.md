Where this is settled:

- Microsoft Learn, "SetFileTime function (fileapi.h)" — settles that the Win32 API used by timestamp-editing tools writes the `$STANDARD_INFORMATION` times, while the `$FILE_NAME` set is written by the file system when metadata such as the name changes.
- Microsoft Learn, "File Times" (Windows file I/O documentation) — settles the Win32 update rules for creation, access and write times that forensic comparison tooling relies on.
- NTFS Documentation (Richard Russon and Yuval Fledel), MFT record and attribute-type sections — settles the on-disk layout parsers read: attribute type `0x10` `$STANDARD_INFORMATION` and `0x30` `$FILE_NAME`, each carrying its own FILETIME set.
- Windows Internals, 7th edition, Part 2, the NTFS chapter — settles the update behaviour of the two timestamp sets and why the file-system set is written before the API-visible one.
- [MS-FSCC]: File System Control Codes, `FILE_BASIC_INFORMATION` — settles the FILETIME unit of 100-nanosecond intervals since 1601-01-01 UTC, which is what makes a whole-second or zero sub-second value an anomaly.
