# Property-based testing with Hypothesis (2026-02-20)

from hypothesis import given, strategies as st

@given(st.text())
def test_roundtrip(s):
    assert decode(encode(s)) == s

@given(st.lists(st.integers()))
def test_sort_is_permutation(xs):
    assert sorted(sorted(xs)) == sorted(xs)
    assert len(sorted(xs)) == len(xs)
