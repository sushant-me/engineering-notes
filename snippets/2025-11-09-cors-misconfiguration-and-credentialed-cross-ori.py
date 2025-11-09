# CORS misconfiguration and credentialed cross-origin reads (2025-11-09)

# vulnerable
origin = request.headers.get("Origin", "")
resp.headers["Access-Control-Allow-Origin"] = origin
resp.headers["Access-Control-Allow-Credentials"] = "true"

# correct
ALLOWED = {"https://app.example.com", "https://admin.example.com"}
if request.headers.get("Origin") in ALLOWED:
    resp.headers["Access-Control-Allow-Origin"] = request.headers["Origin"]
    resp.headers["Vary"] = "Origin"
