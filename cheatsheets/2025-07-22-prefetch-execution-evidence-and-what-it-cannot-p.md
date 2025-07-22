Prefetch files are `C:\Windows\Prefetch\<EXECUTABLE>-<8 hex>.pf`, where the hash is derived from the full path, so the same binary elsewhere produces a separate file.

| field | meaning |
|---|---|
| `SourceFilename` | the `.pf` name, including the path-derived hash |
| `RunCount` | loader completions, not successful runs |
| `LastRun` (up to 8) | timestamps in the file's own FILETIME form, usually UTC |
| `VolumeSerialNumber` / `VolumeCreated` | which volume the image came from; a second volume means removable media |
| `Directories` / `Files` | paths touched during roughly the first ten seconds only |
| `PreviousRun0`..`7` | the historical run slots, newest first |

- Parse: `PECmd.exe -d C:\Windows\Prefetch --csv C:\out --csvf prefetch.csv`, then `PECmd.exe -f <file>.pf` for a single record.
- Single-file detail: `PECmd.exe -f 'C:\Windows\Prefetch\CMD.EXE-7A7AAEAF.pf' --json C:\out`.
- Wiped or disabled: `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters\EnablePrefetcher` — `0` off, `3` applications and boot.

Gotchas: absence proves nothing — cleaner tools delete the directory, policy disables it, and Windows Server editions ship with it off by default. And a run count is not execution evidence of anything beyond the loader reaching the image.
