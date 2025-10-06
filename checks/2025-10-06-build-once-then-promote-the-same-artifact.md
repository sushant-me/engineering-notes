**A tag is a mutable pointer and a digest is not, so promotion has to record the digest: the same tag can name two different manifests an hour apart, and only the digest says which one is running.**

```python
python3 - <<'PY'
import hashlib, json
d = lambda o: "sha256:" + hashlib.sha256(json.dumps(o, sort_keys=True).encode()).hexdigest()
v1, v2 = {"layers": ["app@1.0"]}, {"layers": ["app@1.0", "hotfix@1"]}
reg = {"api:abc123": d(v1), "api:latest": d(v1)}
reg["api:latest"] = d(v2)                       # the floating tag is repointed
print("commit tag", reg["api:abc123"][:19])
print("latest tag", reg["api:latest"][:19], "same manifest:", reg["api:latest"] == reg["api:abc123"])
PY
```
The two lines print different digests while the commit tag's value is unchanged, which is what `docker inspect --format='{{index .RepoDigests 0}}' registry/api:$GIT_SHA` returns for the built image.
Failure looks like a deployment record that names only `api:latest` — after the tag moves there is no way to tell which commit produced the running containers, and two environments that resolved the same tag can be running different code.
