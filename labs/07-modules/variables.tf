variable "project_name" {
  type    = string
  default = "terraform-associate-lab"
}

variable "environment" {
  type    = string
  default = "dev"
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment needs to be one of this dev, staging, prod"
  }
}

variable "owner" {
  type    = string
  default = "pedro"
}
