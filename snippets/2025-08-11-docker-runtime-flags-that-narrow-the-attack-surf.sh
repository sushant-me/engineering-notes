# Docker runtime flags that narrow the attack surface (2025-08-11)

docker run --rm -it \
  --read-only --tmpfs /tmp:rw,noexec,nosuid \
  --cap-drop ALL --security-opt no-new-privileges \
  --user 1000:1000 alpine sh
