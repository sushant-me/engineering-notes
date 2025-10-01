The lock file pins provider builds by hash; module versions are pinned separately, in the module block.

```hcl
terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.60" }   # a constraint, not a version
  }
}
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.8.1"          # exact; a branch or tag ref can move under you
}
```

```bash
terraform providers                                          # what the config resolves to now
terraform init -upgrade                                      # move the lock within the constraints
terraform providers lock -platform=linux_amd64 -platform=darwin_arm64
```

Gotchas: `.terraform.lock.hcl` must be committed or every machine resolves its own provider build, and a lock that lacks the runner's platform fails with `does not have a package available for your current platform`. Deleting the lock file re-resolves silently to the newest version matching the constraint; `terraform init -upgrade` is the explicit way to do that.
