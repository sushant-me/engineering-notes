# count versus for_each in Terraform (2025-09-30)

resource "aws_s3_bucket" "logs" {
  for_each = toset(var.team_names)
  bucket   = "logs-${each.key}"
}

output "bucket_ids" {
  value = { for k, b in aws_s3_bucket.logs : k => b.id }
}
