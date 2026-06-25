resource "random_id" "suffix" {
  byte_length = 3
}

resource "local_file" "config_summary" {
  filename = "${path.module}/${local.name_prefix}-${random_id.suffix.hex}.txt"

  content = jsonencode({
    project_name       = var.project_name
    environment        = var.environment
    owner              = var.owner
    enable_monitoring  = var.enable_monitoring
    instance_count     = var.instance_count
    allowed_regions    = var.allowed_regions
    common_tags        = local.common_tags
    node_group         = var.node_group
    node_group_summary = local.node_group_summary
  })
}
