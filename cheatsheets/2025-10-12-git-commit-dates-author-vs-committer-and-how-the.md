Two dates are stored per commit: the author date from when the change was written, and the committer date from when the object was created.

| item | value |
|---|---|
| author date | `%aI` (strict ISO), `%ad`, `%at` (epoch seconds) |
| committer date | `%cI`, `%cd`, `%ct` |
| set both at commit time | `GIT_AUTHOR_DATE`, `GIT_COMMITTER_DATE` |
| amend the author date only | `git commit --amend --no-edit --date='2025-10-12T15:30:00+05:45'` |
| align them after a rebase | `git rebase --committer-date-is-author-date <base>` |
| inspect both | `git log --format='%h author=%aI committer=%cI %s'` |
| one commit | `git show -s --format='%aI %cI'` |

Gotchas: the contribution calendar is keyed off the author date together with the offset written into it, so a commit authored at `2025-10-12T20:00:00-05:00` is 01:00 UTC on the 13th and still counts on the 12th.
`--date=` on `git log` changes the display only, and a rewrite such as `rebase` or `filter-repo` moves the committer date while leaving the author date alone unless you pass `--reset-author` or set the variables.
