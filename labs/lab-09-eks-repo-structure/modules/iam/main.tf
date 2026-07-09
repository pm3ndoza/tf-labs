locals {
  name_prefix = "${var.project_name}-${var.environment}"

  cluster_role_arn = "arn:aws:iam::123456789012:role/${local.name_prefix}-eks-cluster-role"
  node_role_arn    = "arn:aws:iam::123456789012:role/${local.name_prefix}-eks-node-role"
}
