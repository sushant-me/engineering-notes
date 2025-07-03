**A private package name is only safe when its scope resolves to one registry: `npm config get @acme:registry` must print the internal host, and no `extra-index-url` may add a second index that pip will search.**

```bash
npm config get @acme:registry      # must be the internal registry, not npmjs.org
npm config get registry            # the fallback any unscoped name resolves through
grep -rns 'extra-index-url' /etc/pip.conf ~/.pip/pip.conf ~/.config/pip/pip.conf 2>/dev/null
```

The first two lines print the internal host for the pinned scope and the public default that any unscoped name resolves through, and the `grep` finds no `extra-index-url` in any pip configuration file, so no second index can supply a higher version of an internal name.

Failure looks like `@acme:registry` printing `undefined` - the scope is not pinned, so npm falls back to the default registry and a public `@acme/<internal-name>` becomes installable - or a line such as `~/.config/pip/pip.conf:2:extra-index-url = https://pypi.org/simple` appearing, or `PIP_EXTRA_INDEX_URL` being set in the environment, either of which adds a second index that a public package with a higher version can win.
