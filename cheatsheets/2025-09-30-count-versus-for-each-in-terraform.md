`count` identifies instances by position and `for_each` identifies them by key; only the second survives an edit to the middle of the collection.

| | `count` | `for_each` |
|---|---|---|
| collection | a list or a number | a map or a set of strings |
| identity | `count.index` | `each.key` / `each.value` |
| remove the first of three | the remaining two are destroyed and recreated | only the removed instance changes |
| address in state | `aws_s3_bucket.b[0]` | `aws_s3_bucket.b["logs"]` |
| list input | `count = length(var.names)` | `for_each = toset(var.names)` |
| refactor | `terraform state mv` per address | keys stay put, nothing to move |

Gotchas: a `for_each` key must be known at plan time, so a set derived from a resource attribute fails with `The "for_each" value depends on resource attributes that cannot be determined until apply`.
`toset()` collapses duplicate list entries into one instance, so a list with repeats creates fewer resources than it has elements, silently.
