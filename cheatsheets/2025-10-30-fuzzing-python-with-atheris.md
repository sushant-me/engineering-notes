Atheris is libFuzzer driven from Python: `TestOneInput(data: bytes)` is the harness and the usual libFuzzer flags apply.

| invocation | effect |
|---|---|
| `python3 fuzz.py corpus/ -max_total_time=60 -max_len=4096` | fuzz for a minute with inputs capped at 4 KiB |
| `python3 fuzz.py corpus/ -runs=100000 -rss_limit_mb=2048` | bounded run with a memory ceiling |
| `python3 fuzz.py -dict=keywords.dict corpus/` | feed a dictionary of tokens the parser expects |
| `python3 fuzz.py corpus/ -print_final_stats=1` | coverage and exec/s summary at exit |
| `atheris.instrument_imports()` | must run before the module under test is imported |
| `atheris.Setup(sys.argv, TestOneInput)` then `atheris.Fuzz()` | harness wiring; `sys.argv` carries the corpus and the flags |
| crash artefact | `crash-<sha1>` beside the corpus, replayed with `python3 fuzz.py crash-<sha1>` |

Gotchas: only code imported after `instrument_imports()` is instrumented, so a module imported at the top of the file contributes no coverage and the fuzzer hunts blind.
An unseeded random value, the clock or a network call makes an input that crashed once impossible to replay, which turns a real bug into an unreproducible report.
