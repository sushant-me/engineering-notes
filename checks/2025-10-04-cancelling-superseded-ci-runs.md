**A concurrency group only cancels what shares the group, so the group key is the entire behaviour — check the key before trusting the cancellation.**

```bash
# what each workflow groups on
grep -rn -A2 '^concurrency:' .github/workflows/

# recent runs of one workflow: more than one queued/in_progress run for the
# same ref means cancellation is not firing
gh run list --workflow=ci.yml --limit 10 --json status,headBranch,createdAt
```

Confirmed when a burst of pushes leaves exactly one `in_progress` run for the branch and the earlier ones are marked `cancelled`.

Failure looks like several `queued` runs for the same branch. The usual cause is a group key of `${{ github.workflow }}` instead of `${{ github.ref }}`, or a workflow that runs only on `pull_request` while the pushes land on the branch — nothing shares a group, so nothing is ever cancelled.
