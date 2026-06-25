variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "owner" {
  description = "Owner of the infrastructure."
  type        = string
}

variable "enable_monitoring" {
  description = "Whether monitoring is enabled."
  type        = bool
  default     = true
}

variable "instance_count" {
  description = "Number of instances."
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 5
    error_message = "instance_count must be between 1 and 5."
  }
}

variable "allowed_regions" {
  description = "Allowed AWS regions for this project."
  type        = list(string)
  default     = ["us-east-1", "us-east-2"]
}

variable "cost_center" {
  description = "Cost center tags by environment."
  type        = map(string)
  default = {
    dev     = "cc-dev-001"
    staging = "cc-stg-001"
    prod    = "cc-prod-001"
  }
}

variable "node_group" {
  description = "Example EKS node group settings."
  type = object({
    instance_type = string
    min_size      = number
    max_size      = number
    desired_size  = number
  })

  default = {
    instance_type = "t3.medium"
    min_size      = 1
    max_size      = 3
    desired_size  = 2
  }

  validation {
    condition     = var.node_group.min_size <= var.node_group.desired_size && var.node_group.desired_size <= var.node_group.max_size
    error_message = "node_group desired_size must be between min_size and max_size."
  }
}

variable "team" {
  type        = string
  description = "Platform para la cual va a ser desplegado"
  default     = "platform"


  validation {
    condition     = contains(["platform", "devops", "sre"], var.team)
    error_message = " Team must be in platform,devops,sre"
  }

}
