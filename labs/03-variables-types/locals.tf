locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "terraform"
    CostCenter  = var.cost_center[var.environment]
  }

  node_group_summary = "${var.node_group.desired_size}x ${var.node_group.instance_type}"

  owner_label = "team-${var.team}"

}
