# Lifecycle meta-arguments that change the blast radius (2025-10-02)

lifecycle {
  create_before_destroy = true
  prevent_destroy       = true
  ignore_changes        = [tags["LastModified"], desired_count]
}
