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

variable "cluster_role_arn" {
  type        = string
  description = "IAM role ARN for the EKS cluster."
}

variable "node_role_arn" {
  type        = string
  description = "IAM role ARN for EKS nodes."
}
variable "eks_version" {
  type        = string
  description = "IAM role ARN for EKS nodes."

}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for EKS."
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
