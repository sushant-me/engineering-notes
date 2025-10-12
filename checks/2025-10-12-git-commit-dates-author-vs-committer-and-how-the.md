**Author date and committer date answer different questions, so read both before drawing a conclusion from a commit timeline.**

```bash
# both timestamps, strict ISO-8601
git log -5 --format='%h  author=%aI  committer=%cI  %s'

# a rebase keeps the author date and moves the committer date
git rebase -i HEAD~3
git log -3 --format='%h  author=%aI  committer=%cI'
```

Confirmed when the author dates are unchanged after the rebase and the committer dates are the current time.

Failure looks like an author date that moved with the rewrite: that is `--reset-author` (or `--amend --reset-author`), which discards the original authorship timestamp. A second failure mode is comparing a local commit's date against a remote's without checking the timezone offset — `%aI` carries the offset, and `%ad` with a default format does not.
