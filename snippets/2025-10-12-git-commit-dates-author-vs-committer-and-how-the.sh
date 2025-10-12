# Git commit dates: author vs committer, and how the contribution graph reads them (2025-10-12)

# both dates in strict ISO-8601
git log --format='%h  author=%aI  committer=%cI  %s'

# author one commit at a specific moment (both fields)
GIT_AUTHOR_DATE='2025-10-12T15:30:00+05:45' \
GIT_COMMITTER_DATE='2025-10-12T15:30:00+05:45' \
git commit -m 'notes: ...'
