**A `RUN --mount=type=cache` directory is a BuildKit cache record rather than an image layer, so its contents appear in the builder's cache store and in no layer of the produced image.**

```bash
docker buildx ls
docker buildx du --verbose | grep -E '^(ID|Description|Type|Size):' | head -12
docker history --no-trunc cache-demo:latest | head -5
```

`docker buildx ls` shows an active builder with a BuildKit version (required for the mount syntax); the cache records from `buildx du` include entries for the mounted targets, and `docker history` shows only the `RUN` instruction with its metadata and no trace of the module cache.

A failure is `docker buildx ls` reporting no builder or `docker buildx du` erroring: the legacy builder does not implement the syntax, and `DOCKER_BUILDKIT=0 docker build` fails outright with `Unknown flag: mount` on the same Dockerfile.
