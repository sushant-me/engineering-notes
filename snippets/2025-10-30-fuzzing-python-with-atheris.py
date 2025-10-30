# Fuzzing Python with Atheris (2025-10-30)

import atheris, sys

def TestOneInput(data: bytes) -> None:
    try:
        parse_config(data.decode("utf-8", "replace"))
    except (ValueError, KeyError):
        return          # expected on malformed input

atheris.Setup(sys.argv, TestOneInput, max_len=4096)
atheris.Fuzz()
