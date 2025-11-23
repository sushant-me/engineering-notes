# Hash length extension: why H(secret || message) is broken (2025-11-23)

# vulnerable
mac = sha256(secret + message).hexdigest()

# correct
import hmac, hashlib
mac = hmac.new(secret, message, hashlib.sha256).hexdigest()
