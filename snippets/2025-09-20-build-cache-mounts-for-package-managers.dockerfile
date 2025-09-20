# Build cache mounts for package managers (2025-09-20)

# syntax=docker/dockerfile:1
FROM golang:1.24
WORKDIR /src
RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    go build -o /out/app ./cmd/app
