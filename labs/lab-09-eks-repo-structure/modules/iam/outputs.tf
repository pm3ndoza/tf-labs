output "cluster_role_arn" {
  description = "Simulated EKS cluster IAM role ARN."
  value       = local.cluster_role_arn
}

output "node_role_arn" {
  description = "Simulated EKS node IAM role ARN."
  value       = local.node_role_arn
}
