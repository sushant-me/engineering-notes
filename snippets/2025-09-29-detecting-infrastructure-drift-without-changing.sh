# Detecting infrastructure drift without changing it (2025-09-29)

terraform plan -refresh-only -out=drift.tfplan

terraform show -json drift.tfplan \
  | jq -r '.resource_drift[]?.address'
