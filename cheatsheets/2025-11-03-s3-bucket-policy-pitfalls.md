A bucket policy is evaluated at the bucket and ACLs are a separate legacy mechanism, while account-level Block Public Access overrides both.

| element | what it decides |
|---|---|
| `Principal` | `"*"` is anonymous; `{"AWS": "*"}` is any authenticated principal |
| `Action` | `s3:ListBucket` is bucket-level, `s3:GetObject` is object-level |
| `Resource` | `arn:aws:s3:::bucket` for list, `arn:aws:s3:::bucket/*` for objects |
| `Condition` | `aws:SecureTransport`, `aws:SourceVpce`, `aws:PrincipalOrgID`, `s3:prefix` |
| evaluation | an explicit `Deny` beats any `Allow`; an unmatched request is implicitly denied |

```json
{"Version":"2012-10-17","Statement":[{"Sid":"DenyInsecure","Effect":"Deny","Principal":"*",
  "Action":"s3:*","Resource":["arn:aws:s3:::bucket","arn:aws:s3:::bucket/*"],
  "Condition":{"Bool":{"aws:SecureTransport":"false"}}}]}
```

Gotcha: `"Action":"s3:*"` with only an object ARN looks scoped and still grants every object-level action; and a public policy is not an error once Block Public Access is on, it simply makes the bucket unreachable anonymously.
