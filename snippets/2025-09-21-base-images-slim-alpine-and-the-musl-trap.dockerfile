# Base images: slim, alpine and the musl trap (2025-09-21)

FROM python:3.13-alpine
# musl: no manylinux wheels, so extensions are built from source
RUN apk add --no-cache build-base libffi-dev
