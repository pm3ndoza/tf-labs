variable "project_name" {
  type        = string
  description = "Project name used for backend resources."
}

variable "environment" {
  type        = string
  description = "Environment used for backend naming."
}

variable "region" {
  type        = string
  description = "AWS region."
}

variable "state_bucket_name" {
  type        = string
  description = "S3 bucket name for Terraform remote state."
}
