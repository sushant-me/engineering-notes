**A prefetch file proves the loader mapped the image, not that the program ran to completion, and the hash in the filename is derived from the full path so the same binary elsewhere produces a second file.**

```bash
python3 -c "
import hashlib
def pf_name(path):                      # illustrates the path-derived naming, not the Windows hash algorithm
    name = path.replace(chr(92), '/').rsplit('/', 1)[-1].upper()
    return name + '-' + hashlib.sha256(path.upper().encode()).hexdigest()[:8].upper() + '.pf'
for p in (r'C:\Windows\System32\cmd.exe', r'C:\Users\Public\cmd.exe', r'E:\cmd.exe'):
    print(pf_name(p))
print('same bytes, three prefetch files: the name hashes the path, not the image')
"
ls -la "/mnt/c/Windows/Prefetch" 2>/dev/null ||
  echo "run PECmd.exe -d C:\\Windows\\Prefetch --csv C:\\out --csvf prefetch.csv and read RunCount / LastRun / Volume"
```

The three printed names share the `CMD.EXE-` prefix but carry three different hashes, which is why a binary executed from a USB stick leaves a record separate from the one on the system disk. On a Windows host PECmd gives one CSV row per `.pf` with `SourceFilename`, `RunCount`, up to eight `LastRun` times and `VolumeSerialNumber`.
Failure looks like expecting the file and directory lists to be complete — they cover roughly the first ten seconds of execution — or treating a run count as proof the program did anything useful, since a binary that crashes on startup still increments it.
