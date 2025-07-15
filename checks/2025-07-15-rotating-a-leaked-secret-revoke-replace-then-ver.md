**Rotation is only done when the revoked value fails everywhere; deleting the file or the commit must not disturb objects that already exist, because rewriting history is not revocation.**

```bash
cd "$(mktemp -d)" && git init -q . && printf 'TOKEN=old-secret-value\n' > secret.env
git add secret.env && git -c user.email=a@b -c user.name=a commit -qm "add env"
blob=$(git rev-parse HEAD:secret.env)
git rm -q secret.env && git -c user.email=a@b -c user.name=a commit -qm "remove leaked env"
test ! -e secret.env && echo "path gone; object still reachable: $(git cat-file -t "$blob")"
git cat-file -p "$blob"        # the leaked value, still recoverable from history
printf 'revoked? curl -s -o /dev/null -w "%%{http_code}\\n" -H "Authorization: Bearer old-secret-value" https://api.example/v1/me -> expect 401\n'
```

The check prints `path gone; object still reachable: blob` and then dumps `TOKEN=old-secret-value`, which is the point: removal from the working tree changes nothing about the exposure. The rotation itself is verified with the live call, which must answer `401` for the old value and `200` for the replacement.
Failure looks like a `200` from the old credential after deployment, an object that has become unreachable before the secret was revoked, or a repository purge run while the credential was still valid.
