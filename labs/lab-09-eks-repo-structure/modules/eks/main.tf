locals {
  cluster_name     = "${var.project_name}-${var.environment}-eks"
  cluster_endpoint = "https://${local.cluster_name}.${var.region}.eks.amazonaws.com"
}
