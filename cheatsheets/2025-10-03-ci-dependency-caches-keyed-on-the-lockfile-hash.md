Cache the package manager's download directory, key it on a hash of the lockfile, and give it a prefix fallback so a miss still restores something useful.

| ecosystem | path | key |
|---|---|---|
| npm | `~/.npm` | `npm-${{ hashFiles('**/package-lock.json') }}` |
| yarn | `~/.cache/yarn` | `yarn-${{ hashFiles('**/yarn.lock') }}` |
| pip | `~/.cache/pip` | `pip-${{ hashFiles('**/requirements*.txt') }}` |
| poetry | `~/.cache/pypoetry` | `poetry-${{ hashFiles('**/poetry.lock') }}` |
| Go | `~/go/pkg/mod` | `go-${{ hashFiles('**/go.sum') }}` |
| Cargo | `~/.cargo/registry` | `cargo-${{ hashFiles('**/Cargo.lock') }}` |
| fallback | - | `restore-keys: <prefix>-` restores the nearest older entry on a miss |
| scope | - | per repository and branch; evicted after seven days without a read |

Gotchas: `hashFiles` returns an empty string when the glob matches nothing, so a path typo silently produces one permanent key shared by every branch. Never cache `node_modules` or a virtualenv - the installed tree records absolute paths and platform-specific binaries, and a restored copy is wrong in ways the install step will not notice.
