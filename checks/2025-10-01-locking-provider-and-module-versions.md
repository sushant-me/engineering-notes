**`.terraform.lock.hcl` records the exact provider versions and package hashes that `terraform init` selected, so committing it is what makes a laptop and a CI runner resolve the same build.**

```bash
terraform providers
grep -E 'provider |version|h1:|zh:' .terraform.lock.hcl | head -12
terraform init -input=false
```

`terraform providers` prints the tree with the selected version (for example `provider[registry.terraform.io/hashicorp/aws] 5.60.1`), and each lock entry carries one `version` line plus `h1:` (package) and `zh:` (directory) hashes per platform.

A failure is `terraform init` rewriting the lock, reporting `locked provider ... does not match configured version constraint`, or CI failing with `provider ... does not have a package available for your current platform`: the committed lock was generated on a different platform set, which `terraform providers lock -platform=linux_amd64 -platform=darwin_arm64` is what fixes.
