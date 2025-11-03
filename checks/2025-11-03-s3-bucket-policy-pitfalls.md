**A statement that uses `"Principal": "*"` is not public by itself; it is public when an anonymous caller satisfies its condition, and `s3:ListBucket` (bucket ARN) and `s3:GetObject` (object ARN) must each be granted at their own resource level.**

```bash
aws s3api get-bucket-policy --bucket example-bucket --query Policy --output text | jq . > /tmp/policy.json
jq -r '.Statement[]
  | select((.Principal | if type=="string" then . else .AWS end) == "*")
  | select((.Condition // {}) == {})
  | "anonymous: \(.Action) on \(.Resource)"' /tmp/policy.json
aws s3api get-public-access-block --bucket example-bucket
```

Confirmation: the `jq` query prints nothing, because every wildcard principal carries a condition such as `aws:SecureTransport` or a source-VPC restriction, and `get-public-access-block` returns all four settings as `true`.

Failure looks like that query listing `anonymous: s3:* on arn:aws:s3:::example-bucket/*`, which grants read and list to anyone, or the public access block call returning `NoSuchPublicAccessBlockConfiguration`, which leaves the policy as the only control.
