# Build once, then promote the same artifact (2025-10-06)

docker build -t registry/api:"${GIT_SHA}" .
docker push registry/api:"${GIT_SHA}"

DIGEST=$(docker inspect --format='{{index .RepoDigests 0}}' registry/api:"${GIT_SHA}")
kubectl set image deploy/api "api=${DIGEST}"
