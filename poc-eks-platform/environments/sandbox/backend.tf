terraform {
  backend "s3" {
    bucket       = "some-backend"
    key          = "environments/sandbox/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
