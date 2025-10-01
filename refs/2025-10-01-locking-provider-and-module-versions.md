Where this is settled: what the lock file records, what version constraints mean, and how a module source is pinned.

- Terraform documentation, *Dependency Lock File* — the exact provider versions and package hashes recorded in `.terraform.lock.hcl`, and when it is rewritten.
- Terraform documentation, *Version Constraints* — `~>`, `>=` and `=` in `required_providers`, and why `terraform init -upgrade` is the deliberate way to move the lock.
- Terraform documentation, *Module Blocks* — `source` with a registry address plus `version`, and why a branch or tag ref is not a reproducible pin.
- Terraform documentation, `terraform providers lock` — recording hashes for several platforms and checksum sources up front so CI does not have to re-sign them.
- Terraform documentation, *Command: init* — `-upgrade` to move the lock forward, and `-lockfile=readonly` to fail rather than write a new one in CI.
