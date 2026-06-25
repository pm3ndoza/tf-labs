module "config_file" {
  source = "./modules/config_file"

  project_name = var.project_name
  environment  = var.environment

  content_lines = [
    "This file was created from a child module.",
    "The root module passed values into this module."
  ]

  tags = {
    Environment = var.environment
    Owner       = var.owner
    Project     = var.project_name
  }
}
