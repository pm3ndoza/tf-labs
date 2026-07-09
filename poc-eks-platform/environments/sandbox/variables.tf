variable "project_name" {
  type        = string
  description = "Project name used for naming resources."
}

variable "environment" {
  type        = string
  description = "Environment name."
  validation {
    condition     = contains(["sandbox"], var.environment)
    error_message = "Environment must be sandbox."
  }
}

variable "region" {
  type        = string
  description = "AWS region"

}
variable "eks_version" {
  type        = string
  description = "AWS region"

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
    error_message = "Public subnets must match with the az available"
  }
}
variable "private_subnet_cidrs" {
  type        = list(string)
  description = ""
  validation {
    condition     = length(var.private_subnet_cidrs) == length(var.availability_zones)
    error_message = "Private subnets must match with the az available"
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

variable "node_instance_types" {
  type        = list(string)
  description = "Tipo de instancias para los nodos"
}

variable "access_entries" {
  type = map(object({
    principal_arn = string
    policy_arn    = string
    access_scope = object({
      type       = string
      namespaces = optional(list(string), [])
    })
  }))

  description = "EKS access entries and access policy associations."
  default     = {}
}
