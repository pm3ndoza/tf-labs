output "state_bucket_name" {
  description = "S3 bucket name for Terraform remote state."
  value       = module.terraform_state_bucket.bucket_name
}

output "state_bucket_arn" {
  description = "S3 bucket ARN for Terraform remote state."
  value       = module.terraform_state_bucket.bucket_arn
}
