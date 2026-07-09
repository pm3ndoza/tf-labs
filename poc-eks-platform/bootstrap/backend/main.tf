module "terraform_state_bucket" {
  source = "../../modules/s3-state-bucket"

  bucket_name = var.state_bucket_name
}
