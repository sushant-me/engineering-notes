**A dependency cache is invalidated only by its key, so the key must hash the lockfile and the cached path must be the package manager's download directory rather than an installed tree.**

```bash
grep -rn 'hashFiles' .github/workflows/
sha256sum package-lock.json | cut -c1-16
```

The key expression names a lockfile that is actually in the repository, for example `key: npm-${{ hashFiles('**/package-lock.json') }}`, and the hash printed is what changes when a dependency is added or pinned while an edit to application source leaves it identical.

A failure is a key built from `package.json`, a fixed version string, or `node_modules` as the cached path: a range such as `^4.17.0` does not change when the resolved version does, so the entry is never invalidated by the event that matters, and a restored `node_modules` carries absolute paths and platform-specific binaries from whichever runner wrote it.
