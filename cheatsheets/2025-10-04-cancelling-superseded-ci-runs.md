A `concurrency` group serialises or cancels runs that share its key, and `cancel-in-progress: true` is what turns a queue of superseded pushes into a single running build.

```yaml
concurrency:
  group: ci-${{ github.ref }}      # one group per branch or tag
  cancel-in-progress: true         # cancel the older run in that group
jobs:
  test:
    strategy:
      fail-fast: true              # cancel the remaining matrix legs on first failure
      matrix: { python: ["3.11", "3.12", "3.13"] }
```

| group key | effect |
|---|---|
| `${{ github.ref }}` | one group per branch; the usual CI choice |
| `${{ github.workflow }}-${{ github.ref }}` | needed when several workflows would otherwise share a group |
| `${{ github.event.pull_request.number }}` | one group per pull request across pushes |

Gotchas: putting a deploy workflow in the same group with `cancel-in-progress: true` lets a later push kill a production deploy, so exclude the protected ref with a ternary such as `${{ github.ref != 'refs/heads/main' }}`. `fail-fast` only cancels the other legs of the same matrix, not unrelated jobs, and a cancelled run reports as cancelled rather than failed, so a required status check that expects success can hang.
