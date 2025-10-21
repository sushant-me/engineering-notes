# JWT algorithm confusion: RS256 verified as HS256 (2025-10-21)

# vulnerable
jwt.decode(token, key=public_pem, algorithms=jwt.algorithms.get_default_algorithms())

# correct: pin the algorithm and the exact key material
jwt.decode(token, key=public_pem, algorithms=["RS256"],
           options={"require": ["exp", "iss", "aud"]})
