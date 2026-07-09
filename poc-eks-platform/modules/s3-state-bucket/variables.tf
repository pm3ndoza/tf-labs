variable "bucket_name" {
  type        = string
  description = "Name of the S3 bucket used for Terraform state."
}

variable "force_destroy" {
  type        = bool
  description = "Whether to allow Terraform to destroy the bucket even if it contains objects."
  default     = false
}
