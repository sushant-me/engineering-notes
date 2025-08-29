# Hashing evidence at acquisition time (2025-08-29)

dc3dd if=/dev/sdb of=/evidence/disk.img hash=sha256 log=/evidence/acq.log
sha256sum /evidence/disk.img    # compare with the value recorded in acq.log
