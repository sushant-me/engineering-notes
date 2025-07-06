# The lockfile is the real dependency set (2025-07-06)

npm ci                                     # exact lockfile, fails on drift
pip install --require-hashes -r requirements.txt
# go.sum is verified automatically; do not delete it to make a build pass
