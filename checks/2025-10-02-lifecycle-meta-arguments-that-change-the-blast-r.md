**`prevent_destroy` turns a destructive plan into an error instead of an apply, so the guard rail is observable in `terraform plan` before anything is touched.**

```bash
mkdir -p /tmp/tflife && cd /tmp/tflife
printf 'resource "terraform_data" "keep" {\n  lifecycle { prevent_destroy = true }\n}\n' > main.tf
terraform init -input=false >/dev/null && terraform apply -auto-approve >/dev/null
printf '\n' > main.tf
terraform plan -no-color
```

Removing the resource from the configuration makes the plan stop with `Error: Instance cannot be destroyed` and `Resource terraform_data.keep has lifecycle.prevent_destroy set, but the plan calls for this resource to be destroyed`, quoting the line in `main.tf` that holds the block.

A failure is a plan that completes with `Plan: 0 to add, 0 to change, 1 to destroy`: the block was removed, the resource was renamed to a new address, or the state was edited with `terraform state rm`, and `prevent_destroy` covers none of those.
