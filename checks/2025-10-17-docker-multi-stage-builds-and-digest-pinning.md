**A digest-pinned base and a runtime stage with no toolchain are both verifiable from the Dockerfile and the built image, not from the tag that was typed at the prompt.**

```bash
grep -nE '^FROM ' Dockerfile                  # every FROM should end in @sha256:<64 hex>
docker image inspect myapp:latest --format '{{.Config.User}} {{len .RootFS.Layers}}'
docker history --no-trunc myapp:latest | grep -ciE '(apt-get|apk add|go build|pip install)'
```

Confirmation: each `FROM` line ends in `@sha256:` followed by 64 hex digits, `Config.User` prints the non-root user such as `nonroot` rather than an empty string (empty means root), and the history count is 0 because the builder stage left no layer in the final image.

Failure looks like a mutable tag such as `golang:latest` on the first `FROM`, which lets a rebuild compile against different bytes than the ones reviewed, or a final image that still carries a package-manager or compiler layer, which is what the `grep` count above 0 reports.
