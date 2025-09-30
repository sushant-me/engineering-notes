**`count` identifies instances by their position in a list and `for_each` identifies them by key, so removing one element from a list re-indexes everything after it.**

```bash
mkdir -p /tmp/tfcount && cd /tmp/tfcount
cat > main.tf <<'HCL'
locals { teams = ["alpha","beta","gamma"] }
resource "terraform_data" "by_count" { count = length(local.teams)  input = local.teams[count.index] }
resource "terraform_data" "by_each"  { for_each = toset(local.teams) input = each.key }
HCL
terraform init -input=false >/dev/null && terraform apply -auto-approve >/dev/null
sed -i 's/"beta",//' main.tf
terraform plan -no-color | grep -E '^  #|^Plan:'
```

Removing `beta` makes the plan show `-/+ destroy and then create replacement` for `terraform_data.by_count[1]` (its input changes from `beta` to `gamma`) and a plain destroy of `terraform_data.by_count[2]`, while `by_each` shows only `terraform_data.by_each["beta"]` destroyed.

A failure is `count` presenting the removal as a single destroy with no replacement: that means the instances carry no per-index value, so the shift is invisible in the plan and the demonstration has proved nothing.
