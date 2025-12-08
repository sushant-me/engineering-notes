PKCE binds an authorization code to the client that requested it: the challenge goes on `/authorize` and the raw verifier on the token exchange.

| parameter | request | value |
|---|---|---|
| `code_challenge` | authorize | `BASE64URL(SHA256(code_verifier))`, padding removed |
| `code_challenge_method` | authorize | `S256`; `plain` only for legacy clients |
| `code_verifier` | token | the original 43-128 character random string |
| `state` | both | random per attempt, checked on the callback; protects the flow |
| `redirect_uri` | both | byte-identical in both requests and matched against an allowlist |

```bash
verifier=$(openssl rand -base64 32 | tr '+/' '-_' | tr -d '=')
challenge=$(printf %s "$verifier" | openssl dgst -binary -sha256 | openssl base64 | tr '+/' '-_' | tr -d '=')
printf 'code_challenge=%s&code_challenge_method=S256\n' "$challenge"
```

Gotcha: PKCE is not client authentication, so a public client still presents no secret; and a stolen code accompanied by its verifier still works, which is why `redirect_uri` must be exact and `state` must be verified.
