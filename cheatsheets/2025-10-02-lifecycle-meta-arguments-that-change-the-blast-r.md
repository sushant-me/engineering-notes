`lifecycle` is a meta-argument block that changes how Terraform replaces, guards and diffs a resource.

```hcl
lifecycle {
  create_before_destroy = true
  prevent_destroy       = true
  ignore_changes        = [tags["LastModified"], desired_count]
  replace_triggered_by  = [aws_kms_key.app.id]
}
```

| argument | effect |
|---|---|
| `create_before_destroy` | the replacement is created before the original is destroyed |
| `prevent_destroy` | a plan that would destroy the resource fails instead of applying |
| `ignore_changes` | listed attributes are not diffed; `all` ignores every attribute |
| `replace_triggered_by` | forces replacement when a referenced value changes |
| `precondition` / `postcondition` | assertions evaluated during plan and apply |

Gotcha: `ignore_changes` compares the configuration attribute path, so `tags["LastModified"]` works while a bare `tags` silently ignores every tag; and `prevent_destroy` stops guarding the instant the block is deleted, so it protects an apply rather than acting as a backup.
