1. Reading the committer date as authorship: a rebase, cherry-pick or `git am` writes a new committer date while the author date survives.
   Symptom: a commit at the top of a date-sorted log whose `%aI` shows it was written months earlier.
2. Assuming the calendar groups by UTC: the graph is keyed off the author date with the offset baked into it, so `2025-10-12T20:00:00-05:00` is 01:00 UTC on the 13th and still counts on the 12th.
   Symptom: a total that disagrees with an export of the same range grouped by UTC.
3. Back-dating with the wrong flag: `git log --date=` changes the display only, `git commit --date=` sets the author date, and the committer date still records today.
   Symptom: `%aI` looks right while `%cI` is the moment of the edit, and the commit sorts as new.
4. Expecting a history rewrite to move both dates: `filter-repo` and `rebase` rewrite committer dates and preserve author dates unless told otherwise.
   Symptom: after a repository migration every commit object is new while the contribution history is unchanged.
