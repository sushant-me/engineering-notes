# Rotating a leaked secret: revoke, replace, then verify (2025-07-15)

# revoke, then prove the old credential no longer works
curl -s -o /dev/null -w '%{http_code}\n' -H "Authorization: Bearer $OLD_TOKEN" \
  https://api.example/v1/me      # expect 401
