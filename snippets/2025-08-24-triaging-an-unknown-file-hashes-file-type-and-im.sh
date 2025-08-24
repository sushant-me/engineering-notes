# Triaging an unknown file: hashes, file type and imports (2025-08-24)

sha256sum sample.bin
file sample.bin
strings -n 8 sample.bin | sort -u | head -40
