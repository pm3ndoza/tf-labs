variable "project_name" {
  type        = string
  description = "Project name used for naming resources."
}

variable "environment" {
  type        = string
  description = "Environment name."
}

variable "cluster_name" {
  type        = string
  description = "EKS cluster name."
}

variable "cluster_endpoint" {
  type        = string
  description = "EKS cluster endpoint."
}
