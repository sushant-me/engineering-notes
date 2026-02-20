**Hypothesis does not just find a failing input, it shrinks it: a property that fails for every list reports the smallest counterexample rather than the random one that tripped it first.**

```bash
python3 - <<'PY'
from hypothesis import given, settings, strategies as st

@settings(max_examples=200)
@given(st.lists(st.integers()))
def prop(xs):
    assert len(sorted(xs)) == len(xs)
    assert sorted(xs) != sorted(xs)

prop()
PY
```

Expected output: a traceback ending with `Falsifying example: prop(xs=[])` and `AssertionError` on the second assertion - the search tried larger lists first and then shrank to the empty list, which is the minimal input that still violates the property; the same shrinker turns a 900-element failing list into the three elements that matter.

A failure looks like `ModuleNotFoundError: No module named 'hypothesis'` (the package is not installed for this interpreter, so run `python3 -m pip install hypothesis` in the environment under test), or a `Falsifying example:` printed with the full random list, which means shrinking was disabled or the timeout/health-check gave up first.
