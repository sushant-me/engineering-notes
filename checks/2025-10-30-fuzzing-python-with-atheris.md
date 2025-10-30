**Atheris drives a `TestOneInput(data: bytes)` entry point and treats an uncaught exception as a crash, so the harness must be a pure function of its bytes for the report to replay.**
```bash
python3 -c "import atheris;print('atheris',atheris.__version__,'Setup:',hasattr(atheris,'Setup'),'Fuzz:',hasattr(atheris,'Fuzz'))" 2>/dev/null || echo "atheris not installed: python3 -m pip install atheris"
python3 -c "
def f(d):
    if d.startswith(b'CRASH'): raise RuntimeError('unhandled parser error')
for _ in (1, 2):
    try: f(b'CRASH')
    except RuntimeError as e: print('crash on replay:', e)
"
```

With Atheris installed the first line reports its version with `Setup: True Fuzz: True`, and the second raises the same `unhandled parser error` on both replays - the deterministic reproducer libFuzzer files.
Failure looks like an `atheris not installed` line on a host that should have it, or two different outcomes for the same bytes because the harness reads the clock, a socket or unseeded randomness.
