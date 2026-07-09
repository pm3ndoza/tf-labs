variable "project_name" {
  type        = string
  description = "Project name used for naming resources."

}

variable "environment" {
  type        = string
  description = "Environment name."
  validation {
    condition     = contains(["sandbox"], var.environment)
    error_message = "Environment must be sandbox"
  }

}

variable "region" {
  type        = string
  description = "REgion"

}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the vpc"
}
variable "availability_zones" {
  type        = list(string)
  description = "Availavility zones"
}
variable "public_subnet_cidrs" {
  type        = list(string)
  description = ""
  validation {
    condition     = length(var.public_subnet_cidrs) == length(var.availability_zones)
    error_message = "Public subnets mush match with the az available"
  }
}
variable "private_subnet_cidrs" {
  type        = list(string)
  description = ""
  validation {
    condition     = length(var.private_subnet_cidrs) == length(var.availability_zones)
    error_message = "Private subnets mush match with the az available"
  }
}
variable "enable_nat_gateway" {
  type        = bool
  description = ""
}
variable "single_nat_gateway" {
  type        = bool
  description = ""
}
