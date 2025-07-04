**Edit distance flags a dependency name that impersonates one you already install: a small distance to a real distribution name, combined with a first release date that is days old and no repository link.**

```bash
python3 - <<'PY'
import difflib, importlib.metadata as md
have = {d.metadata["Name"].lower() for d in md.distributions() if d.metadata["Name"]}
print(difflib.get_close_matches("reqeusts", sorted(have), n=3, cutoff=0.85))
PY
```

The output that confirms it: with `requests` installed this prints `['requests']`, so a candidate call that returns a name you already depend on is the impersonation pattern rather than an unfamiliar package.

What failure looks like: an empty list on a host with nothing installed proves nothing, so run the same distance check against the names in the lockfile instead of against an empty environment.
