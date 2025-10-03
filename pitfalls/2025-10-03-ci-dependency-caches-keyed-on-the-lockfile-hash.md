1. Caching the installed tree. `node_modules` and virtualenvs embed absolute paths and platform-specific binaries, so a cache restored on another runner or OS resolves against the wrong interpreter; the symptom is `ModuleNotFoundError` for a package that is visibly present.

2. Keying on a branch or run id. A key that changes every run never restores and one that never changes serves stale dependencies, because the lockfile hash is the only input that tracks what is being cached.

3. Omitting `restore-keys`. With only an exact key, any lockfile edit is a total miss and the install refetches the whole tree; a prefix fallback restores the nearest older cache and only the delta is downloaded.

4. Assuming caches are global. Entries are scoped to the repository and branch, and an entry not read for seven days is evicted, so the first run after a quiet week reinstalls everything and the cache looks broken.

5. Hashing a glob that reaches nested projects. `hashFiles('**/package-lock.json')` picks up every lockfile in the tree, including a vendored or example project, so an unrelated edit invalidates the cache for the whole job.
