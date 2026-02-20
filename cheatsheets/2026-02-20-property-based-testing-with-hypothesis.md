Hypothesis generates inputs from strategies, searches for a failing one, then shrinks it to a minimal counterexample printed as `Falsifying example:`.

| Task | Code |
|---|---|
| Basic property | `@given(st.integers())` |
| Round-trip | `@given(st.text())` then `assert decode(encode(s)) == s` |
| Composite input | `st.builds(User, name=st.text(), age=st.integers(0, 130))` |
| Constrain the domain | `st.integers(min_value=1)`, `st.text(alphabet="ab")`, `st.lists(..., max_size=8)` |
| Precondition | `assume(x > 0)` - counts filtered examples, too many gives `Unsatisfiable` |
| Settings | `@settings(max_examples=500, deadline=None, suppress_health_check=[...])` |
| Pin a regression | `@example(0)` above `@given` |
| Local example database | `.hypothesis/examples/` - replayed before fresh generation |
| Reproduce a failure | `python -m pytest --hypothesis-seed=<seed>` |
| Stateful model | `RuleBasedStateMachine` with `@rule` and `@invariant` |

- Keep the generator honest: a strategy that only emits well-formed input never exercises the parser's rejection paths, so mix in raw bytes or `st.one_of` with malformed shapes.
- `assume` filters examples while a bare `return` silently counts them as passing, and any clock, randomness, network or shared state in the test makes the failure `Flaky` and the printed counterexample unreproducible.
