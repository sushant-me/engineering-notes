# Docker seccomp profiles (2025-12-03)

docker run --rm -i \
  --security-opt seccomp=./profile.json \
  --security-opt no-new-privileges \
  --cap-drop ALL \
  myimage:latest
