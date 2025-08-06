# A running process whose binary is deleted (2025-08-06)

ls -l /proc/*/exe 2>/dev/null | grep '(deleted)'
cp /proc/1234/exe /evidence/recovered.bin && sha256sum /evidence/recovered.bin
