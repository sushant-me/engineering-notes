`RUN --mount=type=cache` gives a package-manager cache that persists between builds without being committed to any layer, and it requires BuildKit.

```dockerfile
# syntax=docker/dockerfile:1
RUN --mount=type=cache,target=/root/.cache/pip \
    --mount=type=cache,target=/root/.cargo/registry,sharing=locked \
    pip install -r requirements.txt
```

| option | values |
|---|---|
| `target` | absolute path inside the build container |
| `id` | cache identity; defaults to `target` |
| `sharing` | `shared` (default), `locked`, `private` |
| `from` | build stage whose filesystem supplies the mount point |
| `rw` / `mode` / `uid` / `gid` | mount permissions |

Gotcha: the mount exists only for the instruction that declares it, so nothing written there is visible to a later `RUN` or in `docker history`; the legacy builder rejects `RUN --mount=` unless BuildKit is enabled.
