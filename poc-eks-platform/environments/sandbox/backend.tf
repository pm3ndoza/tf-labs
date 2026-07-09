terraform {
  backend "s3" {
    bucket       = "pormel-internal-eks-sandbox-us-east-1-tfstate-125832268136"
    key          = "environments/sandbox/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
