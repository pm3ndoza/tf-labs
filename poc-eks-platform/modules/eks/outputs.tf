output "cluster_name" {
  description = "Simulated EKS cluster name."
  value       = aws_eks_cluster.this.name
}

output "cluster_endpoint" {
  description = "Simulated EKS cluster endpoint."
  value       = aws_eks_cluster.this.endpoint
}
