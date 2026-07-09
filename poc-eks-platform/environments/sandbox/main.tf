data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

module "vpc" {
  source = "../../modules/vpc"

  project_name = var.project_name
  environment  = var.environment
  region       = var.region

  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  enable_nat_gateway   = var.enable_nat_gateway
  single_nat_gateway   = var.single_nat_gateway
}

module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  environment  = var.environment
  region       = var.region
  #account_id   = data.aws_caller_identity.current.account_id
}

module "eks" {
  source = "../../modules/eks"

  project_name = var.project_name
  environment  = var.environment
  region       = var.region

  cluster_role_arn   = module.iam.cluster_role_arn
  node_role_arn      = module.iam.node_role_arn
  private_subnet_ids = module.vpc.private_subnet_ids
  eks_version        = var.eks_version

  access_entries = var.access_entries

  node_instance_types = var.node_instance_types
  depends_on          = [module.iam]
}

# module "addons" {
#   source = "../../modules/addons"

#   project_name     = var.project_name
#   environment      = var.environment
#   cluster_name     = module.eks.cluster_name
#   cluster_endpoint = module.eks.cluster_endpoint
# }
