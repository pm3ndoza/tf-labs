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
