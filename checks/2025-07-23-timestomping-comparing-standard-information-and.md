**A timestomped file has its `$STANDARD_INFORMATION` creation time earlier than its `$FILE_NAME` creation time, because `SetFileTime` only rewrites the SI set.**

```bash
python3 -c "
import datetime
si = datetime.datetime(2024,1,1,9,0,0)          # written by SetFileTime, whole seconds
fn = datetime.datetime(2025,6,23,14,31,07,482)  # written by the file system on create
print('SI created :', si, ' (sub-second = 0)')
print('FN created :', fn)
print('anomaly    :', 'SI < FN -> timestomped' if si < fn else 'consistent')
print('precision  : FN carries 100 ns ticks; a 0 in the last three places is normal for SI writes')
"
```

The comparison prints `SI < FN -> timestomped`: the file system wrote the `$FILE_NAME` set when the file was created, and any value in `$STANDARD_INFORMATION` earlier than that cannot have come from normal operation. MFTECmd's CSV makes the same comparison per row through the `Created0x10` and `Created0x30` columns.
Failure looks like treating any sub-second-zero timestamp as proof of tampering — some tools and filesystems write whole seconds legitimately — or comparing the two sets on a file that was renamed, since the rename updates `$FILE_NAME` and hides the original difference.
