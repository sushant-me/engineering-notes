# Bash strict mode without the footguns (2025-10-25)

#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
trap 'echo "failed at line $LINENO" >&2' ERR

grep -q pattern file.txt || { echo "missing"; exit 1; }
