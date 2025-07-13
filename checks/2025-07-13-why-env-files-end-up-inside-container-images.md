**An image layer is an additive tar: a file written by an early `COPY . .` stays inside that layer's blob even after a later layer replaces or empties the path in the merged filesystem.**
```bash
python3 - <<'PY'
import io, tarfile
buf = io.BytesIO()
with tarfile.open(fileobj=buf, mode="w") as t:
    i = tarfile.TarInfo(".env"); i.size = 11; t.addfile(i, io.BytesIO(b"KEY=leaked\n"))
t = tarfile.open(fileobj=io.BytesIO(buf.getvalue()))
print("first layer still holds:", t.extractfile(".env").read())
PY
```

The tar built for the first layer still carries the secret, which is what `docker save <image> | tar -x` exposes even though the container filesystem shows an empty `.env`.
Failure looks like auditing only the running container (`docker run --rm <image> cat .env` prints nothing) and concluding the image carries no credential.
