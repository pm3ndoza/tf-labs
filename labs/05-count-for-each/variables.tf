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

variable "environment_descriptions" {
  type = map(string)
  default = {
    "dev"     = "Development Environmet"
    "staging" = "Staging Environmet"
    "prod"    = " Production Environmet"
  }
}

variable "flie_count" {
  type    = number
  default = 3

  validation {
    condition     = (var.flie_count >= 1 && var.flie_count <= 5)
    error_message = "file_count must be between 1 and 5 "
  }
}
