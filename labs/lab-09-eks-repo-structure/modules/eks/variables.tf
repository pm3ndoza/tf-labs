variable "project_name" {
  type        = string
  description = "Project name used for naming resources."
}

variable "environment" {
  type        = string
  description = "Environment name."
}

variable "region" {
  type        = string
  description = "AWS region."
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where EKS will be created."
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for EKS."
}

variable "cluster_role_arn" {
  type        = string
  description = "IAM role ARN for the EKS cluster."
}

variable "node_role_arn" {
  type        = string
  description = "IAM role ARN for EKS nodes."
}
