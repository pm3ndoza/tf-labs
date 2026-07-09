output "vpc_id" {
  value       = aws_vpc.this.id
  description = "Vpc Id"
}

output "private_subnet_ids" {
  value       = values(aws_subnet.private)[*].id
  description = " list of private subnets"
}

output "public_subnet_ids" {
  value       = values(aws_subnet.public)[*].id
  description = " list of public subnets"
}


output "cluster_name" {
  description = "EKS cluster name used for Kubernetes-related tags."
  value       = local.cluster_name
}
