variable "project_name" {
  type    = string
  default = "terraform-associate-lab"
}

variable "environment" {
  type    = string
  default = ""
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment needs to be one of this dev, staging, prod"
  }
}

variable "content_lines" {
  type    = list(string)
  default = []

}

variable "tags" {
  type    = map(string)
  default = {}
}
