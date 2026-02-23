# TOCTOU: check-then-use races (2026-02-23)

# vulnerable
if os.path.exists(path):
    with open(path) as fh:      # attacker swaps a symlink here
        data = fh.read()

# correct: one syscall, verify the object you actually hold
fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW)
try:
    st = os.fstat(fd)
    data = os.read(fd, st.st_size)
finally:
    os.close(fd)
